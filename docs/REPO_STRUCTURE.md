# Repository Structure

AgenticLookingGlass should present as one coherent platform. The public repository should grow toward a clean product layout instead of exposing a root full of unrelated upstream clones.

## Recommended Public Layout

```text
AgenticLookingGlass/
├── core/
├── engines/
│   ├── operator/
│   ├── inference/
│   ├── simulation/
│   ├── evolution/
│   └── coding-cockpit/
├── memory/
├── runtime/
├── docs/
├── scripts/
├── workspace/
└── configs/
```

## Directory Intent

| Directory | Purpose |
| --- | --- |
| `core/` | AgenticLookingGlass control plane, policy, routing, audit, and shared contracts. |
| `engines/` | Modular engine integrations. Third-party engines should remain swappable. |
| `memory/` | Shared memory contracts, schemas, adapters, and non-generated memory source assets. |
| `runtime/` | Health checks, launch targets, service status scripts, and runtime documentation. |
| `docs/` | Architecture, roadmap, operating model, decisions, and integration policy. |
| `scripts/` | Windows/PowerShell orchestration, startup, backup, status, and validation scripts. |
| `workspace/` | Operator-controlled working area. Generated workspace content should not be committed. |
| `configs/` | Shared platform and service configuration. Secrets should stay out of Git. |

## Existing Repository Mapping

| Existing Project | Product Role | Intended Clean Target |
| --- | --- | --- |
| `agenticSeek-main` | Autonomous operator engine | `engines/operator` |
| `MiroFish-Offline-main` | Simulation and graph memory lab | `engines/simulation` |
| `ASI-Evolve-main` | Evolution and self-improvement lab | `engines/evolution` |
| `LocalAI-master` | Inference gateway candidate | `engines/inference/localai` |
| Ollama runtime | Current inference substrate | `engines/inference/ollama` docs/scripts, not model blobs |
| `OpenClaude-Portable-main` | Coding cockpit | `engines/coding-cockpit` |

## Current Transition Policy

Do not move the large project folders yet.

The current root may contain upstream clones while the architecture is being designed. Before public presentation, the repository should introduce the clean platform directories and then migrate integrations gradually through one of these patterns:

- submodule-style references
- documented upstream paths
- adapter folders under `engines/`
- minimal patches tracked separately from upstream source
- source imports only after license review

## What Belongs In GitHub

- architecture contracts
- documentation
- PowerShell launch and health scripts
- adapter code
- configuration templates and non-secret shared config
- evaluation harness code
- orchestration policy definitions

## What Does Not Belong In GitHub

- model weights and blobs
- logs
- backups
- local databases
- vector stores
- session memory
- generated workspaces
- secrets
- Docker volumes
- experiment outputs and snapshots
