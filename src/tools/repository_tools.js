export const REPOSITORY_TOOL_DEFS = [
  {
    name: "list_repositories",
    description: "List GitHub repositories accessible to the configured GITHUB_TOKEN.",
    inputSchema: {
      type: "object",
      properties: {
        per_page: { type: "number", description: "Max repositories to return (1-100, default 30)." },
        sort: { type: "string", enum: ["created", "updated", "pushed", "full_name"] },
      },
    },
  },
  {
    name: "inspect_repository",
    description: "Inspect metadata, default branch, size, and permissions of a GitHub repository.",
    inputSchema: {
      type: "object",
      properties: {
        owner: { type: "string" },
        repo: { type: "string" },
      },
    },
  },
  {
    name: "create_repository_when_supported",
    description: "Create a new GitHub repository if GITHUB_TOKEN has repository creation permissions. Requires MCP_AUTH_TOKEN.",
    inputSchema: {
      type: "object",
      required: ["name"],
      properties: {
        name: { type: "string" },
        description: { type: "string" },
        private: { type: "boolean" },
        auto_init: { type: "boolean" },
      },
    },
  },
];

export async function handleRepositoryTool(name, args, ctx) {
  const { github } = ctx;
  switch (name) {
    case "list_repositories":
      return { repositories: await github.listRepositories({ perPage: args.per_page, sort: args.sort }) };
    case "inspect_repository":
      return await github.inspectRepository({ owner: args.owner, repo: args.repo });
    case "create_repository_when_supported":
      return await github.createRepository({
        name: args.name,
        description: args.description,
        isPrivate: args.private,
        autoInit: args.auto_init !== false,
      });
    default:
      return null;
  }
}
