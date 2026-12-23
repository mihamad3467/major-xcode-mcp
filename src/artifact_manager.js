import { redactSecrets } from "./security.js";

export async function listBuildArtifacts(github, args = {}) {
  const artifacts = await github.listArtifacts({
    owner: args.owner,
    repo: args.repo,
    runId: args.run_id,
  });
  return {
    count: artifacts.length,
    artifacts,
  };
}

export async function getArtifactDownloadInfo(github, args) {
  if (!args.artifact_id) {
    throw new Error("artifact_id is required.");
  }
  return github.getArtifactDownloadRedirect({
    owner: args.owner,
    repo: args.repo,
    artifactId: args.artifact_id,
  });
}

export async function inspectBuildResult(github, args) {
  if (!args.run_id) {
    throw new Error("run_id is required.");
  }
  const [run, jobs, artifacts] = await Promise.all([
    github.getWorkflowRun({ owner: args.owner, repo: args.repo, runId: args.run_id }),
    github.getWorkflowJobs({ owner: args.owner, repo: args.repo, runId: args.run_id }),
    github.listArtifacts({ owner: args.owner, repo: args.repo, runId: args.run_id }),
  ]);
  return {
    run,
    jobs,
    artifacts,
    summary: redactSecrets(
      `Run #${run.id} (${run.name}) status=${run.status} conclusion=${run.conclusion || "pending"} artifacts=${artifacts.length}`
    ),
  };
}
