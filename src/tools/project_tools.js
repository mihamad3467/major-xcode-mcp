import { validateFileSize } from "../security.js";

export const PROJECT_TOOL_DEFS = [
  {
    name: "list_project_files",
    description: "List files and directories inside a GitHub repository path.",
    inputSchema: {
      type: "object",
      properties: {
        owner: { type: "string" },
        repo: { type: "string" },
        path: { type: "string", description: "Relative repository path (empty for root)." },
        ref: { type: "string", description: "Branch or ref name." },
      },
    },
  },
  {
    name: "inspect_file",
    description: "Read the UTF-8 contents of a file inside a GitHub repository.",
    inputSchema: {
      type: "object",
      required: ["path"],
      properties: {
        owner: { type: "string" },
        repo: { type: "string" },
        path: { type: "string" },
        ref: { type: "string" },
      },
    },
  },
  {
    name: "create_project_files",
    description: "Create one or more files inside a GitHub repository (safe path validation enforced). Requires MCP_AUTH_TOKEN.",
    inputSchema: {
      type: "object",
      required: ["files"],
      properties: {
        owner: { type: "string" },
        repo: { type: "string" },
        branch: { type: "string" },
        commit_message: { type: "string" },
        files: {
          type: "array",
          items: {
            type: "object",
            required: ["path", "content"],
            properties: {
              path: { type: "string" },
              content: { type: "string" },
            },
          },
        },
      },
    },
  },
  {
    name: "update_project_files",
    description: "Update existing files (or create if missing) inside a GitHub repository. Requires MCP_AUTH_TOKEN.",
    inputSchema: {
      type: "object",
      required: ["files"],
      properties: {
        owner: { type: "string" },
        repo: { type: "string" },
        branch: { type: "string" },
        commit_message: { type: "string" },
        files: {
          type: "array",
          items: {
            type: "object",
            required: ["path", "content"],
            properties: {
              path: { type: "string" },
              content: { type: "string" },
            },
          },
        },
      },
    },
  },
];

async function batchUpsert(github, args) {
  if (!Array.isArray(args.files) || args.files.length === 0) {
    throw new Error("'files' must be a non-empty array.");
  }
  if (args.files.length > 25) {
    throw new Error("Maximum 25 files per batch.");
  }
  const results = [];
  for (const file of args.files) {
    validateFileSize(file.content);
    const res = await github.upsertFile({
      owner: args.owner,
      repo: args.repo,
      path: file.path,
      content: file.content,
      message: args.commit_message || `Sync ${file.path} via major-xcode-mcp`,
      branch: args.branch,
    });
    results.push(res);
  }
  return { count: results.length, files: results };
}

export async function handleProjectTool(name, args, ctx) {
  const { github } = ctx;
  switch (name) {
    case "list_project_files":
      return { entries: await github.listDirectory({ owner: args.owner, repo: args.repo, path: args.path, ref: args.ref }) };
    case "inspect_file":
      return await github.getFile({ owner: args.owner, repo: args.repo, path: args.path, ref: args.ref });
    case "create_project_files":
    case "update_project_files":
      return await batchUpsert(github, args);
    default:
      return null;
  }
}
