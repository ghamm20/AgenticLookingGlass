# AgenticLookingGlass Architecture Contract

Status: Draft v1  
Scope: High-level service contract only. No installation, package changes, or project code modifications are implied by this document.

## 1. Root Directory Standard

The canonical root for the AgenticLookingGlass offline autonomous agent platform is:

```text
E:\AgenticLookingGlass
```

All shared platform assets, service configuration, logs, models, memory stores, workspaces, experiment outputs, and backups should be rooted under this directory unless a future contract explicitly defines an exception.

## 2. Required Root Folders

The platform standard reserves the following root-level folders:

```text
E:\AgenticLookingGlass\models
E:\AgenticLookingGlass\data
E:\AgenticLookingGlass\memory
E:\AgenticLookingGlass\logs
E:\AgenticLookingGlass\configs
E:\AgenticLookingGlass\workspaces
E:\AgenticLookingGlass\evolve
E:\AgenticLookingGlass\runtime
E:\AgenticLookingGlass\backups
```

Folder responsibilities:

| Folder | Purpose |
|---|---|
| `models` | Local model files, Ollama model store, GGUF files, model manifests |
| `data` | Application data, uploads, simulation outputs, persistent service data |
| `memory` | Shared memory stores, vector indexes, graph exports, cross-agent memory artifacts |
| `logs` | Centralized service logs, audit logs, tool-call logs, run histories |
| `configs` | Platform-level configuration, environment templates, service contracts |
| `workspaces` | Agent working directories and project sandboxes |
| `evolve` | ASI-Evolve experiment inputs, outputs, snapshots, evaluations |
| `runtime` | Runtime state, pid files, temporary service coordination data |
| `backups` | Backups of configs, memory, databases, reports, and experiment artifacts |

## 3. Service Ownership

Each included project has a primary role. This avoids duplicated responsibility and keeps the platform modular.

| Service | Ownership |
|---|---|
| LocalAI | Inference gateway |
| AgenticSeek | Primary autonomous orchestrator |
| MiroFish | Simulation and graph memory lab |
| ASI-Evolve | Self-improvement lab |
| OpenClaude | Coding cockpit |

Detailed boundaries:

| Service | Owns | Should Not Own |
|---|---|---|
| LocalAI | Model serving, OpenAI-compatible APIs, embeddings where supported, multimodal inference, future model routing backend | Platform orchestration, user workspaces, autonomous policy |
| AgenticSeek | Live task planning, agent selection, browser/file/code tools, primary autonomous execution loop | Long-term global memory schema, model serving |
| MiroFish | Social simulation, agent population modeling, Neo4j-backed graph memory, simulation reports | General-purpose orchestration, global inference serving |
| ASI-Evolve | Offline experiment loops, candidate generation, evaluation, cognition store, improvement snapshots | Always-on request handling, production task execution |
| OpenClaude | Human-facing coding-agent workflow, portable coding dashboard, coding sessions | Central orchestration, shared memory authority, production model gateway |

## 4. Port Allocation

The following ports are reserved for AgenticLookingGlass. Services must be configured to avoid collisions with this map.

| Service | Port |
|---|---:|
| LocalAI | `8081` |
| SearxNG | `8080` |
| AgenticSeek backend | `7777` |
| AgenticSeek UI | `3001` |
| MiroFish backend | `5001` |
| MiroFish UI | `3002` |
| OpenClaude dashboard | `3003` |
| Neo4j browser | `7474` |
| Neo4j bolt | `7687` |
| Ollama | `11434` |
| OpenClaude proxy | `11435` |

Port contract notes:

- `LocalAI` is the preferred OpenAI-compatible inference gateway and should be addressed as `http://127.0.0.1:8081/v1` once configured.
- `SearxNG` retains `8080` for AgenticSeek search.
- `Ollama` remains reserved on `11434` for components that require Ollama-native APIs, especially native embedding calls.
- UI services must not share `3000`; each UI has a reserved platform port.

## 5. Environment Variables

Required platform-level environment variable:

```powershell
$env:OLLAMA_MODELS = "E:\AgenticLookingGlass\models\ollama"
```

Canonical value:

```text
OLLAMA_MODELS=E:\AgenticLookingGlass\models\ollama
```

This keeps Ollama model storage inside the AgenticLookingGlass root instead of a user-profile or application-default location.

## 6. Model Baseline

Baseline local model:

```text
hf.co/HauhauCS/Qwen3.5-9B-Uncensored-HauhauCS-Aggressive:Q4_K_M
```

Model contract:

- This is the baseline model identifier for initial platform alignment.
- Services should reference this baseline through the central inference gateway where possible.
- Any later model additions should be recorded in a model registry under `E:\AgenticLookingGlass\configs` or `E:\AgenticLookingGlass\models`.

## 7. Startup Order

Required startup order:

1. Storage folders
2. Neo4j
3. LocalAI/Ollama
4. Redis/Valkey
5. SearxNG
6. AgenticSeek
7. MiroFish
8. OpenClaude
9. ASI-Evolve only when experiments run

Startup rationale:

| Step | Reason |
|---|---|
| Storage folders | Every service needs stable paths before launch |
| Neo4j | MiroFish graph memory depends on it |
| LocalAI/Ollama | Agent services need model endpoints before task execution |
| Redis/Valkey | AgenticSeek background/session services depend on it |
| SearxNG | AgenticSeek search tooling depends on it |
| AgenticSeek | Primary orchestrator starts after its dependencies |
| MiroFish | Simulation lab starts after graph and model services |
| OpenClaude | Coding cockpit starts after model gateway is available |
| ASI-Evolve | Experiment runner is not an always-on service |

## 8. Missing Platform Pieces

The current repository set still needs the following platform-level components for a true autonomous operating environment:

| Missing Piece | Purpose |
|---|---|
| Control plane | Windows-aware service launcher, health checker, port validator, status dashboard |
| Shared memory | Cross-agent durable memory that is not locked inside one application |
| Event bus | Asynchronous coordination for long-running jobs and multi-agent workflows |
| Audit log | Unified record of model calls, tool calls, file writes, shell commands, and decisions |
| Permission policy | Explicit autonomy boundaries for file access, shell execution, network use, and approvals |
| Model router | Policy layer for selecting models by task type, cost, latency, context, and capability |
| Evaluation harness | Repeatable benchmarks for ASI-Evolve and agent self-improvement |
| Backup system | Scheduled backups for configs, memory, databases, reports, models metadata, and experiments |

## 9. Known Risks

| Risk | Severity | Mitigation Direction |
|---|---|---|
| Port collisions | High | Enforce the reserved port map before launching services |
| Multiple model servers | High | Prefer LocalAI as gateway; keep Ollama only when native Ollama APIs are required |
| Windows path issues | High | Use PowerShell-aware paths and avoid assuming Bash/Linux path semantics |
| Fragmented memory | High | Define a shared memory service and export/import contracts |
| Unbounded autonomy | High | Add permission policy, audit log, and workspace boundaries before enabling full autonomy |

## 10. Communication Contract

Preferred communication paths:

```text
AgenticSeek -> LocalAI -> models
OpenClaude -> LocalAI -> models
ASI-Evolve -> LocalAI -> models
MiroFish -> LocalAI/Ollama -> models
MiroFish -> Neo4j -> graph memory
AgenticSeek -> SearxNG -> search
AgenticSeek -> Redis/Valkey -> job/session state
```

The platform should prefer HTTP APIs and explicit local ports over implicit process coupling.

## 11. Non-Goals For This Contract

This document does not:

- Install packages.
- Modify project code.
- Create or run services.
- Pull models.
- Change existing project configuration files.
- Define final security policy.
- Define final memory schema.

It establishes the initial architecture contract for future implementation work.
