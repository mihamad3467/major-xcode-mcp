# MAJOR XCODE MCP

An independent **Model Context Protocol (MCP)** server running on **Cloudflare Workers**, backed by **GitHub Actions** runners for real native builds:

- Debian packages (`.deb`) via `ubuntu-latest`
- macOS ARM64 dynamic libraries (`.dylib`) via `macos-latest`
- iOS ARM64 dynamic libraries (`.dylib`, unsigned) via `macos-latest` + `iPhoneOS` SDK

Completely separate from Agent Z — own Worker (`major-xcode-mcp`), own KV namespace (`MAJOR_XCODE_MCP_KV`), own GitHub repository, and own workflows.

## Endpoints

- **MCP JSON-RPC Endpoint**: `POST https://major-xcode-mcp.jjh65249.workers.dev/mcp`
- **Health Endpoint**: `GET https://major-xcode-mcp.jjh65249.workers.dev/health`
- **Root Info**: `GET https://major-xcode-mcp.jjh65249.workers.dev/`

## Implemented MCP Tools (23)

**Repository:** `list_repositories`, `inspect_repository`, `create_repository_when_supported`  
**Project Files:** `list_project_files`, `inspect_file`, `create_project_files`, `update_project_files`  
**Builds:** `build_deb`, `build_macos_dylib`, `build_ios_dylib`, `build_native_project`, `start_build`, `get_build_status`, `cancel_build_when_supported`  
**Artifacts:** `list_artifacts`, `get_artifact_download_link`, `retrieve_build_logs`, `inspect_build_result`  
**Diagnostics:** `check_server_health`, `check_github_connection`, `check_cloudflare_connection`, `check_build_runner_availability`, `diagnose_build_failure`

## Required Cloudflare Secrets

Add these in **Cloudflare Dashboard → Workers & Pages → `major-xcode-mcp` → Settings → Variables and Secrets**:

1. `GITHUB_TOKEN` — Fine-grained GitHub Personal Access Token (`Contents: Read & Write`, `Actions: Read & Write`).
2. `GITHUB_OWNER` — Your GitHub username or organization name.
3. `MCP_AUTH_TOKEN` — A strong random Bearer token protecting mutating/build MCP tools (`Authorization: Bearer <token>`).

## Important iOS Signing Note

Unsigned ARM64 iOS `.dylib` binaries compiled by GitHub Actions are **not** automatically installable on standard iOS devices. Legitimate Apple code signing is required for installation.

## Quick Push to GitHub

```bash
git init -b main
git add .
git commit -m "Initial commit: MAJOR XCODE MCP"
gh repo create major-xcode-mcp --public --source=. --push
```
