import { redactSecrets, sanitizeRepoPath, validateBranch, validateOwner, validateRepoName } from "./security.js";

const GITHUB_API = "https://api.github.com";

export function encodeBase64Utf8(str) {
  const bytes = new TextEncoder().encode(str);
  let binary = "";
  const chunkSize = 0x8000;
  for (let i = 0; i < bytes.length; i += chunkSize) {
    binary += String.fromCharCode(...bytes.subarray(i, i + chunkSize));
  }
  return btoa(binary);
}

export function decodeBase64Utf8(b64) {
  const cleaned = String(b64 || "").replace(/\s+/g, "");
  const binary = atob(cleaned);
  const bytes = new Uint8Array(binary.length);
  for (let i = 0; i < binary.length; i++) {
    bytes[i] = binary.charCodeAt(i);
  }
  return new TextDecoder().decode(bytes);
}

export class GitHubClient {
  constructor(env) {
    this.token = env?.GITHUB_TOKEN || "";
    this.defaultOwner = env?.GITHUB_OWNER || "";
    this.defaultRepo = env?.GITHUB_REPO_NAME || "major-xcode-mcp";
    this.defaultBranch = env?.DEFAULT_BRANCH || "main";
  }

  isConfigured() {
    return Boolean(this.token && this.token.trim().length > 0);
  }

  assertConfigured() {
    if (!this.isConfigured()) {
      const err = new Error(
        "GITHUB_TOKEN secret is not configured. Add it in Cloudflare Dashboard -> Workers & Pages -> major-xcode-mcp -> Settings -> Variables and Secrets."
      );
      err.code = "MISSING_GITHUB_TOKEN";
      throw err;
    }
  }

  resolveOwnerRepo(args = {}) {
    const owner = args.owner || this.defaultOwner;
    const repo = args.repo || this.defaultRepo;
    if (!owner) {
      const err = new Error(
        "GitHub owner is not set. Provide 'owner' argument or configure GITHUB_OWNER in Cloudflare Worker variables/secrets."
      );
      err.code = "MISSING_GITHUB_OWNER";
      throw err;
    }
    return {
      owner: validateOwner(owner),
      repo: validateRepoName(repo),
    };
  }

  async request(path, options = {}) {
    this.assertConfigured();
    const method = options.method || "GET";
    const headers = {
      Accept: options.accept || "application/vnd.github+json",
      Authorization: `Bearer ${this.token}`,
      "User-Agent": "major-xcode-mcp/1.0.0",
      "X-GitHub-Api-Version": "2022-11-28",
      ...(options.headers || {}),
    };
    const fetchOpts = { method, headers };
    if (options.body !== undefined) {
      headers["Content-Type"] = "application/json";
      fetchOpts.body = JSON.stringify(options.body);
    }
    const resp = await fetch(`${GITHUB_API}${path}`, fetchOpts);
    const contentType = resp.headers.get("content-type") || "";
    const rateRemaining = resp.headers.get("x-ratelimit-remaining");
    const rateLimit = resp.headers.get("x-ratelimit-limit");

    if (!resp.ok) {
      let detail = "";
      try {
        const errText = await resp.text();
        detail = redactSecrets(errText).slice(0, 600);
      } catch {
        detail = resp.statusText;
      }
      const err = new Error(`GitHub API ${method} ${path} failed (${resp.status}): ${detail}`);
      err.status = resp.status;
      err.rateRemaining = rateRemaining;
      throw err;
    }

    if (options.rawResponse) {
      return resp;
    }
    if (resp.status === 204) {
      return { ok: true, status: 204, rateRemaining, rateLimit };
    }
    if (contentType.includes("application/json")) {
      const data = await resp.json();
      return { ok: true, status: resp.status, data, rateRemaining, rateLimit };
    }
    const text = await resp.text();
    return { ok: true, status: resp.status, text, rateRemaining, rateLimit };
  }

  async getAuthenticatedUser() {
    const res = await this.request("/user");
    return {
      login: res.data.login,
      id: res.data.id,
      name: res.data.name,
      html_url: res.data.html_url,
      rateRemaining: res.rateRemaining,
      rateLimit: res.rateLimit,
    };
  }

  async listRepositories({ perPage = 30, sort = "updated" } = {}) {
    const clamped = Math.max(1, Math.min(100, Number(perPage) || 30));
    const res = await this.request(`/user/repos?per_page=${clamped}&sort=${encodeURIComponent(sort)}&affiliation=owner,collaborator`);
    return res.data.map(r => ({
      full_name: r.full_name,
      name: r.name,
      owner: r.owner?.login,
      private: r.private,
      default_branch: r.default_branch,
      size: r.size,
      html_url: r.html_url,
      updated_at: r.updated_at,
      permissions: r.permissions,
    }));
  }

  async inspectRepository({ owner, repo }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const res = await this.request(`/repos/${target.owner}/${target.repo}`);
    const r = res.data;
    return {
      full_name: r.full_name,
      private: r.private,
      description: r.description,
      default_branch: r.default_branch,
      size: r.size,
      html_url: r.html_url,
      open_issues_count: r.open_issues_count,
      permissions: r.permissions,
      updated_at: r.updated_at,
    };
  }

  async createRepository({ name, description = "MAJOR XCODE MCP build repository", isPrivate = false, autoInit = true }) {
    const cleanName = validateRepoName(name);
    const res = await this.request("/user/repos", {
      method: "POST",
      body: {
        name: cleanName,
        description,
        private: Boolean(isPrivate),
        auto_init: Boolean(autoInit),
      },
    });
    return {
      full_name: res.data.full_name,
      owner: res.data.owner?.login,
      name: res.data.name,
      private: res.data.private,
      default_branch: res.data.default_branch,
      html_url: res.data.html_url,
    };
  }

  async listDirectory({ owner, repo, path = "", ref }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const cleanPath = path ? sanitizeRepoPath(path) : "";
    const branch = ref ? validateBranch(ref) : this.defaultBranch;
    const urlPath = cleanPath
      ? `/repos/${target.owner}/${target.repo}/contents/${cleanPath}?ref=${encodeURIComponent(branch)}`
      : `/repos/${target.owner}/${target.repo}/contents?ref=${encodeURIComponent(branch)}`;
    const res = await this.request(urlPath);
    const items = Array.isArray(res.data) ? res.data : [res.data];
    return items.map(item => ({
      name: item.name,
      path: item.path,
      type: item.type,
      size: item.size,
      sha: item.sha,
      html_url: item.html_url,
    }));
  }

  async getFile({ owner, repo, path, ref }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const cleanPath = sanitizeRepoPath(path);
    const branch = ref ? validateBranch(ref) : this.defaultBranch;
    const res = await this.request(
      `/repos/${target.owner}/${target.repo}/contents/${cleanPath}?ref=${encodeURIComponent(branch)}`
    );
    if (res.data.type !== "file") {
      throw new Error(`Path '${cleanPath}' is a ${res.data.type}, not a file.`);
    }
    return {
      path: res.data.path,
      sha: res.data.sha,
      size: res.data.size,
      html_url: res.data.html_url,
      content: decodeBase64Utf8(res.data.content || ""),
    };
  }

  async upsertFile({ owner, repo, path, content, message, branch }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const cleanPath = sanitizeRepoPath(path);
    const targetBranch = validateBranch(branch || this.defaultBranch);
    let existingSha = undefined;
    try {
      const existing = await this.request(
        `/repos/${target.owner}/${target.repo}/contents/${cleanPath}?ref=${encodeURIComponent(targetBranch)}`
      );
      if (existing.data?.sha) {
        existingSha = existing.data.sha;
      }
    } catch (err) {
      if (err.status !== 404) throw err;
    }

    const body = {
      message: message || `Update ${cleanPath} via major-xcode-mcp`,
      content: encodeBase64Utf8(content),
      branch: targetBranch,
    };
    if (existingSha) {
      body.sha = existingSha;
    }

    const res = await this.request(`/repos/${target.owner}/${target.repo}/contents/${cleanPath}`, {
      method: "PUT",
      body,
    });
    return {
      path: cleanPath,
      action: existingSha ? "updated" : "created",
      sha: res.data.content?.sha,
      commit_sha: res.data.commit?.sha,
      html_url: res.data.content?.html_url,
    };
  }

  async dispatchWorkflow({ owner, repo, workflowFile, ref, inputs = {} }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const branch = validateBranch(ref || this.defaultBranch);
    await this.request(`/repos/${target.owner}/${target.repo}/actions/workflows/${encodeURIComponent(workflowFile)}/dispatches`, {
      method: "POST",
      body: { ref: branch, inputs },
    });
    return { dispatched: true, owner: target.owner, repo: target.repo, workflowFile, ref: branch };
  }

  async listWorkflowRuns({ owner, repo, workflowFile, perPage = 10 }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const clamped = Math.max(1, Math.min(30, Number(perPage) || 10));
    const path = workflowFile
      ? `/repos/${target.owner}/${target.repo}/actions/workflows/${encodeURIComponent(workflowFile)}/runs?per_page=${clamped}`
      : `/repos/${target.owner}/${target.repo}/actions/runs?per_page=${clamped}`;
    const res = await this.request(path);
    return (res.data.workflow_runs || []).map(run => ({
      id: run.id,
      name: run.name,
      status: run.status,
      conclusion: run.conclusion,
      event: run.event,
      head_branch: run.head_branch,
      head_sha: run.head_sha,
      run_number: run.run_number,
      html_url: run.html_url,
      created_at: run.created_at,
      updated_at: run.updated_at,
    }));
  }

  async getWorkflowRun({ owner, repo, runId }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const id = Number(runId);
    if (!Number.isInteger(id) || id <= 0) throw new Error("Invalid runId.");
    const res = await this.request(`/repos/${target.owner}/${target.repo}/actions/runs/${id}`);
    const run = res.data;
    return {
      id: run.id,
      name: run.name,
      status: run.status,
      conclusion: run.conclusion,
      head_branch: run.head_branch,
      head_sha: run.head_sha,
      html_url: run.html_url,
      created_at: run.created_at,
      updated_at: run.updated_at,
      run_started_at: run.run_started_at,
    };
  }

  async getWorkflowJobs({ owner, repo, runId }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const id = Number(runId);
    if (!Number.isInteger(id) || id <= 0) throw new Error("Invalid runId.");
    const res = await this.request(`/repos/${target.owner}/${target.repo}/actions/runs/${id}/jobs`);
    return (res.data.jobs || []).map(job => ({
      id: job.id,
      name: job.name,
      status: job.status,
      conclusion: job.conclusion,
      runner_name: job.runner_name,
      runner_os: job.labels,
      started_at: job.started_at,
      completed_at: job.completed_at,
      steps: (job.steps || []).map(s => ({
        name: s.name,
        status: s.status,
        conclusion: s.conclusion,
        number: s.number,
      })),
    }));
  }

  async cancelWorkflowRun({ owner, repo, runId }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const id = Number(runId);
    if (!Number.isInteger(id) || id <= 0) throw new Error("Invalid runId.");
    await this.request(`/repos/${target.owner}/${target.repo}/actions/runs/${id}/cancel`, {
      method: "POST",
    });
    return { cancelled: true, run_id: id };
  }

  async listArtifacts({ owner, repo, runId }) {
    const target = this.resolveOwnerRepo({ owner, repo });
    const path = runId
      ? `/repos/${target.owner}/${target.repo}/actions/runs/${Number(runId)}/artifacts`
      : `/repos/${target.owner}/${target.repo}/actions/artifacts?per_page=30`;
    const res = await this.request(path);
    return (res.data.artifacts || []).map(a => ({
      id: a.id,
      name: a.name,
      size_in_bytes: a.size_in_bytes,
      expired: a.expired,
      created_at: a.created_at,
      expires_at: a.expires_at,
      workflow_run_id: a.workflow_run?.id,
      archive_download_url: a.archive_download_url,
    }));
  }

  async getArtifactDownloadRedirect({ owner, repo, artifactId }) {
    this.assertConfigured();
    const target = this.resolveOwnerRepo({ owner, repo });
    const id = Number(artifactId);
    if (!Number.isInteger(id) || id <= 0) throw new Error("Invalid artifactId.");
    const resp = await fetch(`${GITHUB_API}/repos/${target.owner}/${target.repo}/actions/artifacts/${id}/zip`, {
      method: "GET",
      redirect: "manual",
      headers: {
        Accept: "application/vnd.github+json",
        Authorization: `Bearer ${this.token}`,
        "User-Agent": "major-xcode-mcp/1.0.0",
        "X-GitHub-Api-Version": "2022-11-28",
      },
    });
    const location = resp.headers.get("Location");
    if (resp.status === 302 && location) {
      return {
        artifact_id: id,
        download_url: location,
        note: "Signed temporary GitHub Actions download URL (expires shortly).",
      };
    }
    const text = redactSecrets(await resp.text()).slice(0, 400);
    throw new Error(`Unable to obtain download redirect (${resp.status}): ${text}`);
  }

  async getRunLogsSummary({ owner, repo, runId }) {
    const jobs = await this.getWorkflowJobs({ owner, repo, runId });
    const target = this.resolveOwnerRepo({ owner, repo });
    const logSamples = [];
    for (const job of jobs.slice(0, 3)) {
      try {
        const resp = await this.request(`/repos/${target.owner}/${target.repo}/actions/jobs/${job.id}/logs`, {
          rawResponse: true,
        });
        const text = redactSecrets(await resp.text());
        const lines = text.split(/\r?\n/);
        const tail = lines.slice(-120).join("\n");
        logSamples.push({
          job_id: job.id,
          job_name: job.name,
          conclusion: job.conclusion,
          tail_lines: Math.min(lines.length, 120),
          log_tail: tail,
        });
      } catch (err) {
        logSamples.push({
          job_id: job.id,
          job_name: job.name,
          conclusion: job.conclusion,
          error: redactSecrets(err.message),
        });
      }
    }
    return { run_id: Number(runId), jobs, logs: logSamples };
  }
}
