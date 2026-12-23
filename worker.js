import { ALL_TOOLS, SUPPORTED_PROTOCOL_VERSIONS, handleMcpJsonRpc } from "./src/mcp.js";
import { checkRateLimit, getCorsHeaders, redactSecrets } from "./src/security.js";

function jsonResponse(body, status = 200, extraHeaders = {}) {
  return new Response(body === null ? null : JSON.stringify(body, null, 2), {
    status,
    headers: {
      "Content-Type": "application/json; charset=utf-8",
      "X-Content-Type-Options": "nosniff",
      "Cache-Control": "no-store",
      ...extraHeaders,
    },
  });
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const cors = getCorsHeaders(request, env);

    if (request.method === "OPTIONS") {
      return new Response(null, { status: 204, headers: cors });
    }

    try {
      // Health endpoint
      if (url.pathname === "/health") {
        if (request.method !== "GET" && request.method !== "HEAD") {
          return jsonResponse({ error: "Method Not Allowed. Use GET." }, 405, { Allow: "GET, HEAD, OPTIONS", ...cors });
        }
        return jsonResponse(
          {
            status: "ok",
            service: env?.SERVER_NAME || "major-xcode-mcp",
            version: env?.SERVER_VERSION || "1.0.0",
            protocol_versions: SUPPORTED_PROTOCOL_VERSIONS,
            tools_count: ALL_TOOLS.length,
            timestamp: new Date().toISOString(),
            kv_bound: Boolean(env?.MAJOR_XCODE_MCP_KV),
            secrets_configured: {
              GITHUB_TOKEN: Boolean(env?.GITHUB_TOKEN),
              GITHUB_OWNER: Boolean(env?.GITHUB_OWNER),
              MCP_AUTH_TOKEN: Boolean(env?.MCP_AUTH_TOKEN),
            },
            build_backend: "github-actions",
          },
          200,
          cors
        );
      }

      // Root metadata
      if (url.pathname === "/") {
        if (request.method !== "GET") {
          return jsonResponse({ error: "Method Not Allowed" }, 405, { Allow: "GET, OPTIONS", ...cors });
        }
        return jsonResponse(
          {
            name: "MAJOR XCODE MCP",
            description: "Independent MCP server on Cloudflare Workers backed by GitHub Actions native build pipelines.",
            endpoints: {
              mcp: `${url.origin}/mcp`,
              health: `${url.origin}/health`,
            },
            tools_count: ALL_TOOLS.length,
            protocol_versions: SUPPORTED_PROTOCOL_VERSIONS,
          },
          200,
          cors
        );
      }

      // MCP JSON-RPC endpoint
      if (url.pathname === "/mcp") {
        if (request.method !== "POST") {
          return jsonResponse(
            { jsonrpc: "2.0", id: null, error: { code: -32600, message: "Method Not Allowed. Send JSON-RPC via POST /mcp." } },
            405,
            { Allow: "POST, OPTIONS", ...cors }
          );
        }

        const rl = await checkRateLimit(request, env);
        if (!rl.allowed) {
          return jsonResponse(
            { jsonrpc: "2.0", id: null, error: { code: -32000, message: `Rate limit exceeded (${rl.limit}/min). Retry later.` } },
            429,
            { "Retry-After": String(rl.resetInSeconds || 60), ...cors }
          );
        }

        let payload;
        try {
          payload = await request.json();
        } catch {
          return jsonResponse(
            { jsonrpc: "2.0", id: null, error: { code: -32700, message: "Parse error: invalid JSON body." } },
            400,
            cors
          );
        }

        const { status, body } = await handleMcpJsonRpc(payload, request, env);
        return jsonResponse(body, status, cors);
      }

      return jsonResponse({ error: "Not Found", path: url.pathname }, 404, cors);
    } catch (err) {
      return jsonResponse(
        { error: "Internal Server Error", detail: redactSecrets(err?.message || "Unexpected error") },
        500,
        cors
      );
    }
  },
};
