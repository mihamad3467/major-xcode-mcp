/**
 * Security utilities for MAJOR XCODE MCP:
 * - Path traversal protection
 * - Secret redaction
 * - Constant-time bearer auth verification
 * - Target & identifier validation
 * - Lightweight KV/memory rate limiting
 */

const SECRET_PATTERNS = [
  /ghp_[A-Za-z0-9]{20,}/g,
  /github_pat_[A-Za-z0-9_]{20,}/g,
  /gho_[A-Za-z0-9]{20,}/g,
  /ghu_[A-Za-z0-9]{20,}/g,
  /ghs_[A-Za-z0-9]{20,}/g,
  /ghr_[A-Za-z0-9]{20,}/g,
  /sk-[A-Za-z0-9\-_]{20,}/g,
  /Bearer\s+[A-Za-z0-9\-._~+/]+=*/gi,
  /(authorization["']?\s*[:=]\s*["']?)[^\s"',}]+/gi,
  /(token["']?\s*[:=]\s*["']?)[^\s"',}]+/gi,
];

export const ALLOWED_TARGETS = Object.freeze(["deb", "macos-dylib", "ios-dylib"]);

export function redactSecrets(input) {
  if (input === null || input === undefined) return input;
  if (typeof input === "string") {
    let out = input;
    for (const pattern of SECRET_PATTERNS) {
      out = out.replace(pattern, (match, prefix) => {
        if (prefix && /(authorization|token)/i.test(prefix)) {
          return `${prefix}[REDACTED]`;
        }
        return "[REDACTED]";
      });
    }
    return out;
  }
  if (Array.isArray(input)) {
    return input.map(redactSecrets);
  }
  if (typeof input === "object") {
    const clean = {};
    for (const [k, v] of Object.entries(input)) {
      if (/^(authorization|x-api-key|github_token|mcp_auth_token|password|secret)$/i.test(k)) {
        clean[k] = "[REDACTED]";
      } else {
        clean[k] = redactSecrets(v);
      }
    }
    return clean;
  }
  return input;
}

export function sanitizeRepoPath(rawPath) {
  if (typeof rawPath !== "string") {
    throw new Error("Path must be a string.");
  }
  const normalized = rawPath.replace(/\\/g, "/").trim();
  if (!normalized) {
    throw new Error("Path cannot be empty.");
  }
  if (normalized.startsWith("/") || /^[A-Za-z]:/.test(normalized)) {
    throw new Error("Absolute paths are not allowed.");
  }
  if (normalized.includes("\0")) {
    throw new Error("Null bytes are not allowed in paths.");
  }
  const segments = normalized.split("/");
  const cleanSegments = [];
  for (const seg of segments) {
    if (!seg || seg === ".") continue;
    if (seg === "..") {
      throw new Error("Path traversal ('..') is forbidden.");
    }
    if (!/^[A-Za-z0-9._\-+@]+$/.test(seg)) {
      throw new Error(`Invalid path segment: ${seg}`);
    }
    cleanSegments.push(seg);
  }
  if (cleanSegments.length === 0) {
    throw new Error("Resolved path is empty.");
  }
  const joined = cleanSegments.join("/");
  if (joined.startsWith(".git/") || joined === ".git") {
    throw new Error("Direct access to .git internals is forbidden.");
  }
  return joined;
}

export function validateRepoName(name) {
  if (typeof name !== "string" || !/^[A-Za-z0-9._\-]{1,100}$/.test(name)) {
    throw new Error("Invalid repository name. Use 1-100 alphanumeric, '.', '_', or '-' characters.");
  }
  if (name === "." || name === "..") {
    throw new Error("Invalid repository name.");
  }
  return name;
}

export function validateOwner(owner) {
  if (typeof owner !== "string" || !/^[A-Za-z0-9](?:[A-Za-z0-9\-]{0,37}[A-Za-z0-9])?$/.test(owner)) {
    throw new Error("Invalid GitHub owner/username.");
  }
  return owner;
}

export function validateBranch(branch) {
  if (typeof branch !== "string" || !/^[A-Za-z0-9._\-\/]{1,120}$/.test(branch) || branch.includes("..") || branch.startsWith("/")) {
    throw new Error("Invalid branch name.");
  }
  return branch;
}

export function validateBuildTarget(target) {
  if (typeof target !== "string" || !ALLOWED_TARGETS.includes(target)) {
    throw new Error(`Unsupported build target. Allowed targets: ${ALLOWED_TARGETS.join(", ")}`);
  }
  return target;
}

export function validateWorkflowFilename(filename) {
  const allowed = ["build-deb.yml", "build-macos.yml", "build-ios.yml"];
  if (!allowed.includes(filename)) {
    throw new Error(`Unsupported workflow file. Allowed: ${allowed.join(", ")}`);
  }
  return filename;
}

export function validateFileSize(content, maxBytes = 256 * 1024) {
  if (typeof content !== "string") {
    throw new Error("File content must be a UTF-8 string.");
  }
  const size = new TextEncoder().encode(content).byteLength;
  if (size > maxBytes) {
    throw new Error(`File content exceeds maximum allowed size of ${maxBytes} bytes.`);
  }
  return size;
}

export function timingSafeEqual(a, b) {
  if (typeof a !== "string" || typeof b !== "string") return false;
  const enc = new TextEncoder();
  const bufA = enc.encode(a);
  const bufB = enc.encode(b);
  if (bufA.length !== bufB.length) return false;
  let diff = 0;
  for (let i = 0; i < bufA.length; i++) {
    diff |= bufA[i] ^ bufB[i];
  }
  return diff === 0;
}

export function requireAuthIfConfigured(request, env, isSensitive = false) {
  const configuredToken = env?.MCP_AUTH_TOKEN;
  if (!configuredToken) {
    if (isSensitive) {
      return {
        ok: false,
        status: 403,
        error: "Sensitive build/mutation tool blocked: MCP_AUTH_TOKEN secret is not configured in Cloudflare Worker.",
        hint: "Add secret MCP_AUTH_TOKEN in Cloudflare Dashboard -> Workers & Pages -> major-xcode-mcp -> Settings -> Variables and Secrets.",
      };
    }
    return { ok: true, mode: "unconfigured_read_only" };
  }
  const authHeader = request.headers.get("Authorization") || "";
  const match = authHeader.match(/^Bearer\s+(.+)$/i);
  if (!match || !timingSafeEqual(match[1].trim(), configuredToken.trim())) {
    return {
      ok: false,
      status: 401,
      error: "Unauthorized: valid Bearer token required in Authorization header.",
    };
  }
  return { ok: true, mode: "authenticated" };
}

const memoryBuckets = new Map();

export async function checkRateLimit(request, env) {
  const limit = Math.max(10, Math.min(300, Number(env?.MAX_REQUESTS_PER_MINUTE || 60)));
  const ip = request.headers.get("CF-Connecting-IP") || request.headers.get("X-Forwarded-For") || "unknown";
  const minuteBucket = Math.floor(Date.now() / 60000);
  const key = `rl:${ip}:${minuteBucket}`;

  if (env?.MAJOR_XCODE_MCP_KV) {
    try {
      const currentRaw = await env.MAJOR_XCODE_MCP_KV.get(key);
      const current = currentRaw ? Number(currentRaw) : 0;
      if (current >= limit) {
        return { allowed: false, limit, remaining: 0, resetInSeconds: 60 - (Math.floor(Date.now() / 1000) % 60) };
      }
      await env.MAJOR_XCODE_MCP_KV.put(key, String(current + 1), { expirationTtl: 120 });
      return { allowed: true, limit, remaining: limit - current - 1 };
    } catch {
      // Fallback to in-memory limiter if KV hits transient error
    }
  }

  const current = memoryBuckets.get(key) || 0;
  if (current >= limit) {
    return { allowed: false, limit, remaining: 0, resetInSeconds: 60 - (Math.floor(Date.now() / 1000) % 60) };
  }
  memoryBuckets.set(key, current + 1);
  if (memoryBuckets.size > 500) {
    const firstKey = memoryBuckets.keys().next().value;
    if (firstKey) memoryBuckets.delete(firstKey);
  }
  return { allowed: true, limit, remaining: limit - current - 1 };
}

export function getCorsHeaders(request, env) {
  const origin = request.headers.get("Origin");
  const allowedRaw = env?.ALLOWED_ORIGINS || "";
  const headers = {
    "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
    "Access-Control-Allow-Headers": "Content-Type, Authorization, MCP-Protocol-Version, Accept",
    "Access-Control-Max-Age": "86400",
  };
  if (origin && allowedRaw) {
    const allowedList = allowedRaw.split(",").map(s => s.trim()).filter(Boolean);
    if (allowedList.includes("*") || allowedList.includes(origin)) {
      headers["Access-Control-Allow-Origin"] = allowedList.includes("*") ? "*" : origin;
      headers["Vary"] = "Origin";
    }
  }
  return headers;
}
