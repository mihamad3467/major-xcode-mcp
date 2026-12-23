import { redactSecrets } from "../security.js";

export const DIAGNOSTIC_TOOL_DEFS = [
  {
    name: "check_server_health",
    description: "Report Cloudflare Worker health, configured bindings, and secret presence (never exposes secret values).",
    inputSchema: { type: "object", properties: {} },
  },
  {
    name: "check_github_connection",
    description: "Verify live GitHub API authentication using the configured GITHUB_TOKEN secret.",
    inputSchema: { type: "object", properties: {} },
  },
  {
    name: "check_cloudflare_connection",
    description: "Report Cloudflare Worker runtime status and KV binding readiness.",
    inputSchema: { type: "object", properties: {} },
  },
  {
    name: "check_build_runner_availability",
    description: "Check recent GitHub Actions workflow runs and runner labels for build-deb.yml, build-macos.yml, and build-ios.yml.",
    inputSchema: {
      type: "object",
      properties: {
        owner: { type: "string" },
        repo: { type: "string" },
      },
    },
  },
  {
    name: "diagnose_build_failure",
    description: "Analyze a failed GitHub Actions run by inspecting failed steps and redacted log tails.",
    inputSchema: {
      type: "object",
      required: ["run_id"],
      properties: {
        owner: { type: "string" },
        repo: { type: "string" },
        run_id: { type: "number" },
      },
    },
  },
];

export async function handleDiagnosticTool(name, args, ctx) {
  const { github, env } = ctx;
  switch (name) {
    case "check_server_health":
      return {
        status: "ok",
        service: env?.SERVER_NAME || "major-xcode-mcp",
        version: env?.SERVER_VERSION || "1.0.0",
        timestamp: new Date().toISOString(),
        kv_bound: Boolean(env?.MAJOR_XCODE_MCP_KV),
        secrets_configured: {
          GITHUB_TOKEN: Boolean(env?.GITHUB_TOKEN),
          GITHUB_OWNER: Boolean(env?.GITHUB_OWNER),
          MCP_AUTH_TOKEN: Boolean(env?.MCP_AUTH_TOKEN),
        },
        build_backend: "github-actions",
        supported_targets: ["deb", "macos-dylib", "ios-dylib"],
      };
    case "check_github_connection":
      if (!github.isConfigured()) {
        return {
          connected: false,
          reason: "GITHUB_TOKEN secret is not configured in Cloudflare Worker.",
          required_secret: "GITHUB_TOKEN",
          where_to_add: "Cloudflare Dashboard -> Workers & Pages -> major-xcode-mcp -> Settings -> Variables and Secrets",
        };
      }
      try {
        const user = await github.getAuthenticatedUser();
        return { connected: true, user };
      } catch (err) {
        return { connected: false, error: redactSecrets(err.message) };
      }
    case "check_cloudflare_connection": {
      let kvOk = false;
      let kvError = null;
      if (env?.MAJOR_XCODE_MCP_KV) {
        try {
          await env.MAJOR_XCODE_MCP_KV.put("health:probe", new Date().toISOString(), { expirationTtl: 60 });
          const val = await env.MAJOR_XCODE_MCP_KV.get("health:probe");
          kvOk = Boolean(val);
        } catch (err) {
          kvError = redactSecrets(err.message);
        }
      }
      return {
        worker_runtime: "cloudflare-workers",
        kv_bound: Boolean(env?.MAJOR_XCODE_MCP_KV),
        kv_read_write_ok: kvOk,
        kv_error: kvError,
      };
    }
    case "check_build_runner_availability": {
      if (!github.isConfigured()) {
        return {
          available: false,
          reason: "Cannot query GitHub Actions runners without GITHUB_TOKEN.",
          expected_workflows: {
            deb: { file: "build-deb.yml", runner: "ubuntu-latest" },
            "macos-dylib": { file: "build-macos.yml", runner: "macos-latest" },
            "ios-dylib": { file: "build-ios.yml", runner: "macos-latest (iPhoneOS SDK)" },
          },
        };
      }
      const runs = {};
      for (const wf of ["build-deb.yml", "build-macos.yml", "build-ios.yml"]) {
        try {
          const list = await github.listWorkflowRuns({ owner: args.owner, repo: args.repo, workflowFile: wf, perPage: 2 });
          runs[wf] = { ok: true, recent_runs: list };
        } catch (err) {
          runs[wf] = { ok: false, error: redactSecrets(err.message) };
        }
      }
      return { available: true, workflows: runs };
    }
    case "diagnose_build_failure": {
      const logSummary = await github.getRunLogsSummary({ owner: args.owner, repo: args.repo, runId: args.run_id });
      const failedSteps = [];
      for (const job of logSummary.jobs) {
        for (const step of job.steps || []) {
          if (step.conclusion === "failure" || step.conclusion === "cancelled") {
            failedSteps.push({ job: job.name, step: step.name, conclusion: step.conclusion });
          }
        }
      }
      return {
        run_id: Number(args.run_id),
        failed_steps: failedSteps,
        logs: logSummary.logs,
      };
    }
    default:
      return null;
  }
}
