import { GitHubClient } from "./github_client.js";
import { redactSecrets, requireAuthIfConfigured } from "./security.js";
import { REPOSITORY_TOOL_DEFS, handleRepositoryTool } from "./tools/repository_tools.js";
import { PROJECT_TOOL_DEFS, handleProjectTool } from "./tools/project_tools.js";
import { BUILD_TOOL_DEFS, handleBuildTool } from "./tools/build_tools.js";
import { ARTIFACT_TOOL_DEFS, handleArtifactTool } from "./tools/artifact_tools.js";
import { DIAGNOSTIC_TOOL_DEFS, handleDiagnosticTool } from "./tools/diagnostics.js";

export const SUPPORTED_PROTOCOL_VERSIONS = [
  "2025-11-25",
  "2025-06-18",
  "2025-03-26",
  "2024-11-05",
];

const SENSITIVE_TOOLS = new Set([
  "create_repository_when_supported",
  "create_project_files",
  "update_project_files",
  "build_deb",
  "build_macos_dylib",
  "build_ios_dylib",
  "build_native_project",
  "start_build",
  "cancel_build_when_supported",
]);

export const ALL_TOOLS = [
  ...REPOSITORY_TOOL_DEFS,
  ...PROJECT_TOOL_DEFS,
  ...BUILD_TOOL_DEFS,
  ...ARTIFACT_TOOL_DEFS,
  ...DIAGNOSTIC_TOOL_DEFS,
];

function jsonRpcResult(id, result) {
  return { jsonrpc: "2.0", id: id ?? null, result };
}

function jsonRpcError(id, code, message, data) {
  const err = { code, message: redactSecrets(String(message)) };
  if (data !== undefined) err.data = redactSecrets(data);
  return { jsonrpc: "2.0", id: id ?? null, error: err };
}

function negotiateProtocolVersion(requested) {
  if (requested && SUPPORTED_PROTOCOL_VERSIONS.includes(requested)) {
    return requested;
  }
  return SUPPORTED_PROTOCOL_VERSIONS[0];
}

export async function handleMcpJsonRpc(payload, request, env) {
  if (!payload || typeof payload !== "object" || Array.isArray(payload)) {
    return { status: 400, body: jsonRpcError(null, -32600, "Invalid JSON-RPC request object.") };
  }
  if (payload.jsonrpc !== "2.0" || typeof payload.method !== "string") {
    return { status: 400, body: jsonRpcError(payload.id, -32600, "Invalid Request: jsonrpc='2.0' and method string required.") };
  }

  const { id, method, params = {} } = payload;

  // Notifications have no id and return 202 Accepted
  if (method.startsWith("notifications/")) {
    return { status: 202, body: null };
  }

  if (method === "initialize") {
    const version = negotiateProtocolVersion(params.protocolVersion);
    return {
      status: 200,
      body: jsonRpcResult(id, {
        protocolVersion: version,
        capabilities: {
          tools: { listChanged: false },
        },
        serverInfo: {
          name: env?.SERVER_NAME || "major-xcode-mcp",
          version: env?.SERVER_VERSION || "1.0.0",
        },
      }),
    };
  }

  if (method === "ping") {
    return { status: 200, body: jsonRpcResult(id, {}) };
  }

  if (method === "tools/list") {
    return {
      status: 200,
      body: jsonRpcResult(id, { tools: ALL_TOOLS }),
    };
  }

  if (method === "tools/call") {
    const toolName = params?.name;
    const args = params?.arguments && typeof params.arguments === "object" ? params.arguments : {};

    if (!toolName || typeof toolName !== "string") {
      return { status: 400, body: jsonRpcError(id, -32602, "tools/call requires string parameter 'name'.") };
    }

    const exists = ALL_TOOLS.some(t => t.name === toolName);
    if (!exists) {
      return { status: 404, body: jsonRpcError(id, -32601, `Unknown tool: ${toolName}`) };
    }

    if (SENSITIVE_TOOLS.has(toolName)) {
      const auth = requireAuthIfConfigured(request, env, true);
      if (!auth.ok) {
        return {
          status: auth.status,
          body: jsonRpcResult(id, {
            isError: true,
            content: [{ type: "text", text: JSON.stringify(auth, null, 2) }],
          }),
        };
      }
    }

    const github = new GitHubClient(env);
    const ctx = { github, env, request };

    try {
      let result = await handleDiagnosticTool(toolName, args, ctx);
      if (result === null) result = await handleRepositoryTool(toolName, args, ctx);
      if (result === null) result = await handleProjectTool(toolName, args, ctx);
      if (result === null) result = await handleBuildTool(toolName, args, ctx);
      if (result === null) result = await handleArtifactTool(toolName, args, ctx);

      const safeResult = redactSecrets(result);
      return {
        status: 200,
        body: jsonRpcResult(id, {
          content: [{ type: "text", text: JSON.stringify(safeResult, null, 2) }],
          structuredContent: safeResult,
          isError: false,
        }),
      };
    } catch (err) {
      const errorPayload = {
        error: redactSecrets(err.message || String(err)),
        code: err.code || "TOOL_EXECUTION_ERROR",
      };
      return {
        status: 200,
        body: jsonRpcResult(id, {
          isError: true,
          content: [{ type: "text", text: JSON.stringify(errorPayload, null, 2) }],
          structuredContent: errorPayload,
        }),
      };
    }
  }

  return { status: 404, body: jsonRpcError(id, -32601, `Method not found: ${method}`) };
}
