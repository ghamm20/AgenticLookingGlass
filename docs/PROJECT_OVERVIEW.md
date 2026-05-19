# Project Overview

## Vision

AgenticLookingGlass is a unified offline-first agentic operating environment. It is designed to give a Windows operator one local command center for models, agents, memory, simulation, coding, evaluation, and self-improvement.

The root product is not any single engine. AgenticLookingGlass is the operating layer that makes multiple engines cooperate through explicit contracts.

## Architecture

```mermaid
flowchart TD
    Operator["Operator / OpenClaude cockpit"]
    Control["AgenticLookingGlass control plane"]
    Policy["Permission policy + audit log"]
    Router["Model router"]
    Memory["Shared memory layer"]
    Inference["Inference engines: Ollama / LocalAI"]
    AgentOps["Operator engine: AgenticSeek"]
    Simulation["Simulation engine: MiroFish"]
    Evolution["Evolution engine: ASI-Evolve"]
    Workspace["Local workspaces"]

    Operator --> Control
    Control --> Policy
    Control --> Router
    Control --> Memory
    Control --> AgentOps
    Control --> Simulation
    Control --> Evolution
    Router --> Inference
    AgentOps --> Workspace
    Simulation --> Memory
    Evolution --> Workspace
    Policy --> Workspace
```

## Layers

- `core/`: platform control plane, permission model, model routing, audit trail, orchestration contracts.
- `engines/`: modular third-party engines and local adapters.
- `memory/`: shared memory contracts for vector stores, graph memory, lineage, and sessions.
- `runtime/`: health checks, process state, launcher targets, and service validation.
- `docs/`: product architecture, structure, roadmap, and integration policy.
- `scripts/`: PowerShell-first startup, shutdown, status, backup, and validation automation.
- `workspace/`: active operator-controlled work areas.
- `configs/`: shared platform configuration and service-specific configuration.

## Component Roles

| Component | Intended Role | Clean Layout Target |
| --- | --- | --- |
| AgenticSeek | Primary autonomous operator and task orchestrator | `engines/operator` |
| MiroFish | Simulation and graph memory lab | `engines/simulation` |
| ASI-Evolve | Self-improvement and evaluation lab | `engines/evolution` |
| LocalAI/Ollama | Local inference substrate and gateway | `engines/inference` |
| OpenClaude | Coding cockpit and operator dashboard | `engines/coding-cockpit` |

## Phase Plan

1. Foundation: contracts, folders, shared environment, runtime checks, source-control hygiene.
2. Inference: stabilize Ollama, then evaluate LocalAI as the gateway layer.
3. Orchestration: bring up AgenticSeek through a Windows-safe dependency path.
4. Memory: define shared vector, graph, session, and lineage contracts.
5. Simulation: isolate MiroFish as a simulation and memory laboratory.
6. Evolution: run ASI-Evolve only in gated experiment mode.
7. Control plane: add start, stop, status, backup, policy, audit, and routing.
8. Autonomous workflows: allow bounded multi-agent workflows with evaluation and rollback.

## Safety Model

AgenticLookingGlass should default to bounded autonomy.

- No unbounded autonomy by default.
- Human operator remains the authority for installs, deletion, pushes, and irreversible actions.
- Every service should have explicit ports, storage paths, and logs.
- Experiments should run in isolated workspaces.
- Promotion from experiment to stable behavior should require evaluation.
- Audit logs should capture meaningful decisions and actions.

## Memory Model

Memory should be shared by contract, not trapped inside a single engine.

Planned memory layers:

- session memory for short-term task context
- vector memory for retrieval and embeddings
- graph memory for relationships, state, and simulation history
- lineage memory for experiments, decisions, model changes, and evaluations

The memory layer should make it possible for one engine to contribute knowledge without forcing every other engine to adopt its internal database format.

## Evolution Model

Evolution is treated as a lab, not a default runtime behavior.

ASI-Evolve should run only when experiments are explicitly started. Candidate improvements should move through snapshots, evaluations, and promotion gates before affecting the stable platform. The target model is controlled self-improvement, not unattended mutation of the operating environment.
