import { validateBuildTarget, validateFileSize, validateWorkflowFilename } from "./security.js";

const TARGET_WORKFLOWS = Object.freeze({
  deb: "build-deb.yml",
  "macos-dylib": "build-macos.yml",
  "ios-dylib": "build-ios.yml",
});

export function getWorkflowForTarget(target) {
  const valid = validateBuildTarget(target);
  return TARGET_WORKFLOWS[valid];
}

export async function recordBuild(env, record) {
  if (!env?.MAJOR_XCODE_MCP_KV) return;
  try {
    const key = `build:${record.build_id}`;
    await env.MAJOR_XCODE_MCP_KV.put(key, JSON.stringify(record), { expirationTtl: 60 * 60 * 24 * 14 });
    const indexKey = "build:index";
    const existingRaw = await env.MAJOR_XCODE_MCP_KV.get(indexKey);
    const list = existingRaw ? JSON.parse(existingRaw) : [];
    const next = [record.build_id, ...list.filter(x => x !== record.build_id)].slice(0, 50);
    await env.MAJOR_XCODE_MCP_KV.put(indexKey, JSON.stringify(next), { expirationTtl: 60 * 60 * 24 * 30 });
  } catch {
    // Non-fatal cache write failure
  }
}

export async function triggerNativeBuild(github, env, args) {
  const target = validateBuildTarget(args.target);
  const workflowFile = validateWorkflowFilename(getWorkflowForTarget(target));
  const { owner, repo } = github.resolveOwnerRepo(args);
  const branch = args.ref || github.defaultBranch;

  const uploadedFiles = [];
  if (Array.isArray(args.files) && args.files.length > 0) {
    if (args.files.length > 20) {
      throw new Error("A maximum of 20 source files can be uploaded per build request.");
    }
    for (const file of args.files) {
      validateFileSize(file.content);
      const res = await github.upsertFile({
        owner,
        repo,
        path: file.path,
        content: file.content,
        message: `Stage build file ${file.path} for ${target} (${args.build_name || "artifact"})`,
        branch,
      });
      uploadedFiles.push(res);
    }
  }

  const inputs = {};
  if (args.source_file) inputs.source_file = String(args.source_file);
  if (args.output_name) inputs.output_name = String(args.output_name).replace(/[^A-Za-z0-9._\-]/g, "");
  if (target === "deb") {
    if (args.package_name) inputs.package_name = String(args.package_name).toLowerCase().replace(/[^a-z0-9.+\-]/g, "");
    if (args.version) inputs.version = String(args.version).replace(/[^A-Za-z0-9.+~\-]/g, "");
  }

  const dispatchedAt = new Date().toISOString();
  await github.dispatchWorkflow({ owner, repo, workflowFile, ref: branch, inputs });

  // Best-effort lookup of the newly queued run
  let latestRun = null;
  try {
    const runs = await github.listWorkflowRuns({ owner, repo, workflowFile, perPage: 3 });
    latestRun = runs.find(r => r.created_at >= dispatchedAt.slice(0, 16)) || runs[0] || null;
  } catch {
    // Non-fatal
  }

  const buildId = `${target}-${Date.now()}`;
  const record = {
    build_id: buildId,
    target,
    workflow_file: workflowFile,
    owner,
    repo,
    ref: branch,
    inputs,
    uploaded_files: uploadedFiles.map(f => f.path),
    dispatched_at: dispatchedAt,
    run_id: latestRun?.id || null,
    run_url: latestRun?.html_url || null,
    status: latestRun?.status || "queued",
    ios_installability_notice:
      target === "ios-dylib"
        ? "Unsigned ARM64 iOS binaries produced by GitHub Actions are NOT automatically installable on standard iOS devices without legitimate Apple code signing."
        : undefined,
  };

  await recordBuild(env, record);
  return record;
}
