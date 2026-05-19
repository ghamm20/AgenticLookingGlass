# Docker Dependency Decision Note

Date: 2026-05-19

## Current Finding

Docker is currently missing from `PATH` on this Windows host. The AgenticSeek dependency bring-up cannot proceed through Docker until Docker Desktop is installed and available to PowerShell.

No Docker installation was attempted, and no AgenticSeek application code was modified.

## AgenticSeek Docker-Backed Dependencies

AgenticSeek currently expects the following infrastructure dependencies to be available through its Docker Compose setup:

- SearxNG
- Valkey/Redis

SearxNG is planned for port `8080`. Valkey/Redis is expected by AgenticSeek, but the current Compose mapping does not publish Redis/Valkey port `6379` to the Windows host.

## Risk Discovered

The AgenticSeek `docker-compose.yml` does not publish Redis/Valkey `6379` to the Windows host.

This matters if the AgenticSeek backend is run host-native from PowerShell while Redis/Valkey runs inside Docker. In that split mode, the backend may try to reach Redis at `127.0.0.1:6379`, but the container port would not be reachable from Windows unless explicitly published.

This is not necessarily a problem if AgenticSeek is run fully inside Docker later, because container-to-container networking can resolve the Redis service internally.

## Options

### Option A: Install Docker Desktop And Patch Compose

Install Docker Desktop manually, then patch the AgenticSeek Compose file minimally to publish Redis/Valkey `6379` only if the backend will run host-native.

This keeps SearxNG and Valkey aligned with AgenticSeek's expected Docker workflow while preserving Windows-native debugging for the backend and UI.

### Option B: Install Native Redis/Valkey For Windows

Run Redis-compatible storage directly on Windows instead of Docker.

This avoids Docker for the cache/message dependency, but it creates a second Windows-specific setup path and may diverge from AgenticSeek's documented assumptions.

### Option C: Run AgenticSeek Fully In Docker Later

Run AgenticSeek backend, frontend, SearxNG, and Valkey/Redis together in Docker.

This reduces host/container networking issues but makes Windows debugging less direct and requires careful port mapping to preserve the AgenticLookingGlass contract.

### Option D: Skip SearxNG/Redis Temporarily

Skip SearxNG and Redis/Valkey only if AgenticSeek's backend supports running without them.

This should be treated as a temporary diagnostic path, not the target architecture, because it may disable search, queueing, caching, or memory-related behavior.

## Recommended Path

Install Docker Desktop manually, then start only the AgenticSeek dependency services first.

After Docker is available, patch Compose minimally to expose Redis/Valkey `6379` only if the AgenticSeek backend is run host-native from PowerShell. If the backend later runs inside Docker, prefer internal Compose networking instead of publishing unnecessary host ports.

The next bring-up should remain limited to dependencies:

```powershell
docker compose up -d redis searxng
```

Do not install LocalAI, start AgenticSeek, or modify application code until the dependency layer is stable.
