# AgenticLookingGlass Foundation Status

Status: Foundation substrate validated  
Generated: 2026-05-19

## Current Model Runtime

Ollama is the temporary primary inference substrate.

| Item | Value |
|---|---|
| Runtime | Ollama |
| Version | 0.24.0 |
| Host | `127.0.0.1` |
| Port | `11434` |
| Base URL | `http://127.0.0.1:11434` |
| Active model store | `E:\AgenticLookingGlass\models\ollama` |

LocalAI has not been installed yet.

## Validated Models

| Model | Role | Validation |
|---|---|---|
| `llama3.1:8b-instruct-q4_K_M` | Primary chat/instruction model | `/api/generate` returned `OK` |
| `nomic-embed-text:latest` | Embedding model | `/api/embed` returned one 768-dimensional embedding |

## Ports

| Port | Service | Current Status |
|---:|---|---|
| `11434` | Ollama | Active and healthy |
| `8081` | LocalAI | Reserved, free |
| `7777` | AgenticSeek backend | Reserved, free |
| `3001` | AgenticSeek UI | Reserved, free |
| `5001` | MiroFish backend | Reserved, free |
| `3002` | MiroFish UI | Reserved, free |
| `7474` | Neo4j browser | Reserved, free |
| `7687` | Neo4j bolt | Reserved, free |

## Storage Layout

Active platform storage:

```text
E:\AgenticLookingGlass\models\ollama
```

Preserved legacy Ollama storage:

```text
C:\Users\Gordy\.ollama
```

No models were deleted from the legacy C-drive store. The active E-drive store currently contains only the validated Ollama runtime models.

## Health Check Result

Latest runtime health check:

```text
PASS=14 WARN=0 FAIL=0
```

Health log:

```text
E:\AgenticLookingGlass\logs\runtime_health.log
```

Ollama startup log:

```text
E:\AgenticLookingGlass\logs\ollama\startup.log
```

## Incompatible Qwen Model Note

The model below is preserved in the legacy C-drive Ollama store and was not pulled into the active E-drive model store:

```text
hf.co/HauhauCS/Qwen3.5-9B-Uncensored-HauhauCS-Aggressive:Q4_K_M
```

Prior validation showed the blob was present, size-matched, hash-matched, and had a valid GGUF header. Ollama 0.24.0 failed to load it because the GGUF reports architecture `qwen35`, which this Ollama runtime did not support.

Failure class:

```text
Ollama compatibility / unsupported architecture
```

It is not currently classified as a corrupted blob or incomplete pull.

## Current Blocker

Docker Desktop is not installed or not available in `PATH`. AgenticSeek dependency services that rely on Docker, especially SearxNG and Valkey/Redis, should remain paused until Docker Desktop is installed manually and verified from PowerShell.

## Next Recommended Phase

Proceed to the control-plane phase before bringing up higher services.

Recommended next steps:

1. Create a Windows/PowerShell service launcher for AgenticLookingGlass.
2. Make the launcher source `configs\shared\.env.shared`.
3. Ensure Ollama is always started with `OLLAMA_MODELS=E:\AgenticLookingGlass\models\ollama`.
4. Add start/stop/status commands for Ollama first.
5. Only after the control plane is stable, bring up Redis/Valkey and SearxNG for AgenticSeek.

Do not install LocalAI or start AgenticSeek until the launcher can reliably validate the current inference substrate.
