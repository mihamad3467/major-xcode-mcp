import { getArtifactDownloadInfo, inspectBuildResult, listBuildArtifacts } from "../artifact_manager.js";

export const ARTIFACT_TOOL_DEFS = [
  {
    name: "list_artifacts",
    description: "List GitHub Actions build artifacts for the repository or a specific workflow run.",
    inputSchema: {
      type: "object",
      properties: {
        owner: { type: "string" },
        repo: { type: "string" },
        run_id: { type: "number" },
      },
    },
  },
  {
    name: "get_artifact_download_link",
    description: "Obtain a temporary signed download URL for a GitHub Actions artifact.",
    inputSchema: {
      type: "object",
      required: ["artifact_id"],
      properties: {
        owner: { type: "string" },
        repo: { type: "string" },
        artifact_id: { type: "number" },
      },
    },
  },
  {
    name: "retrieve_build_logs",
    description: "Retrieve redacted log tails from jobs of a GitHub Actions workflow run.",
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
  {
    name: "inspect_build_result",
    description: "Inspect full outcome (run metadata, jobs, and artifacts) of a workflow run.",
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

export async function handleArtifactTool(name, args, ctx) {
  const { github } = ctx;
  switch (name) {
    case "list_artifacts":
      return await listBuildArtifacts(github, args);
    case "get_artifact_download_link":
      return await getArtifactDownloadInfo(github, args);
    case "retrieve_build_logs":
      return await github.getRunLogsSummary({ owner: args.owner, repo: args.repo, runId: args.run_id });
    case "inspect_build_result":
      return await inspectBuildResult(github, args);
    default:
      return null;
  }
}
