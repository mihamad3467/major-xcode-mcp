import { triggerNativeBuild } from "../build_manager.js";

const COMMON_BUILD_PROPS = {
  owner: { type: "string" },
  repo: { type: "string" },
  ref: { type: "string" },
  source_file: { type: "string", description: "Relative source file path inside the repo." },
  output_name: { type: "string", description: "Output artifact base name." },
  files: {
    type: "array",
    description: "Optional source files to stage in GitHub before triggering the build.",
    items: {
      type: "object",
      required: ["path", "content"],
      properties: {
        path: { type: "string" },
        content: { type: "string" },
      },
    },
  },
};

export const BUILD_TOOL_DEFS = [
  {
    name: "build_deb",
    description: "Trigger an Ubuntu GitHub Actions workflow to build a real Debian (.deb) package. Requires MCP_AUTH_TOKEN.",
    inputSchema: {
      type: "object",
      properties: {
        ...COMMON_BUILD_PROPS,
        package_name: { type: "string" },
        version: { type: "string" },
      },
    },
  },
  {
    name: "build_macos_dylib",
    description: "Trigger a macOS GitHub Actions runner to compile an ARM64 macOS .dylib. Requires MCP_AUTH_TOKEN.",
    inputSchema: {
      type: "object",
      properties: { ...COMMON_BUILD_PROPS },
    },
  },
  {
    name: "build_ios_dylib",
    description: "Trigger a macOS GitHub Actions runner with the iPhoneOS SDK to compile an unsigned ARM64 iOS .dylib. Note: unsigned outputs are not automatically installable on iOS. Requires MCP_AUTH_TOKEN.",
    inputSchema: {
      type: "object",
      properties: { ...COMMON_BUILD_PROPS },
    },
  },
  {
    name: "build_native_project",
    description: "Dispatch a native build for a specified target ('deb', 'macos-dylib', or 'ios-dylib'). Requires MCP_AUTH_TOKEN.",
    inputSchema: {
      type: "object",
      required: ["target"],
      properties: {
        target: { type: "string", enum: ["deb", "macos-dylib", "ios-dylib"] },
        ...COMMON_BUILD_PROPS,
        package_name: { type: "string" },
        version: { type: "string" },
      },
    },
  },
  {
    name: "start_build",
    description: "Alias to dispatch a tracked GitHub Actions native build workflow. Requires MCP_AUTH_TOKEN.",
    inputSchema: {
      type: "object",
      required: ["target"],
      properties: {
        target: { type: "string", enum: ["deb", "macos-dylib", "ios-dylib"] },
        ...COMMON_BUILD_PROPS,
      },
    },
  },
  {
    name: "get_build_status",
    description: "Get live status and job steps of a GitHub Actions workflow run.",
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
    name: "cancel_build_when_supported",
    description: "Cancel an in-progress GitHub Actions workflow run. Requires MCP_AUTH_TOKEN.",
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

export async function handleBuildTool(name, args, ctx) {
  const { github, env } = ctx;
  switch (name) {
    case "build_deb":
      return await triggerNativeBuild(github, env, { ...args, target: "deb" });
    case "build_macos_dylib":
      return await triggerNativeBuild(github, env, { ...args, target: "macos-dylib" });
    case "build_ios_dylib":
      return await triggerNativeBuild(github, env, { ...args, target: "ios-dylib" });
    case "build_native_project":
    case "start_build":
      return await triggerNativeBuild(github, env, args);
    case "get_build_status": {
      const [run, jobs] = await Promise.all([
        github.getWorkflowRun({ owner: args.owner, repo: args.repo, runId: args.run_id }),
        github.getWorkflowJobs({ owner: args.owner, repo: args.repo, runId: args.run_id }),
      ]);
      return { run, jobs };
    }
    case "cancel_build_when_supported":
      return await github.cancelWorkflowRun({ owner: args.owner, repo: args.repo, runId: args.run_id });
    default:
      return null;
  }
}
