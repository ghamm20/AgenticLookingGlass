# AgenticLookingGlass

AgenticLookingGlass is an offline-first agentic operating environment for Windows: a local command center for inference, orchestration, memory, simulation, coding, evaluation, and controlled self-improvement.

It is not a bucket of cloned repositories. The product is AgenticLookingGlass. Third-party systems are treated as replaceable engines behind stable contracts.

Repository target: https://github.com/ghamm20/AgenticLookingGlass

## What It Is

AgenticLookingGlass is designed to become a one-stop local AI workspace where an operator can:

- run local models from a controlled model store
- orchestrate autonomous agents through explicit permission boundaries
- maintain shared memory across sessions and tools
- simulate workflows before applying them to real workspaces
- evaluate changes before promoting them into stable behavior
- keep code, logs, configs, and runtime state understandable from PowerShell

The platform is intentionally offline-first. Network access may support setup, package retrieval, or optional research, but the target operating mode keeps core models, memory, runtime logs, and workspaces under `E:\AgenticLookingGlass`.

## Platform Layers

```text
AgenticLookingGlass
├── core/        platform contracts, control plane, policy, routing
├── engines/     inference, operator, simulation, evolution, coding cockpit
├── memory/      shared memory contracts and persistent stores
├── runtime/     health checks, local service state, launch targets
├── docs/        architecture, roadmap, integration policy
├── scripts/     PowerShell-first automation and orchestration
├── workspace/   operator-controlled active work areas
└── configs/     shared environment and service configuration
```

The clean public repository should grow toward this layout. Existing upstream project folders remain in place for now and should be mapped into the engine layer deliberately rather than presented as the product itself.

## Engine Map

- AgenticSeek -> `engines/operator`
- MiroFish -> `engines/simulation`
- ASI-Evolve -> `engines/evolution`
- LocalAI/Ollama -> `engines/inference`
- OpenClaude -> `engines/coding-cockpit`

Each engine should communicate through adapters, APIs, config contracts, or launch scripts. The root platform should avoid invasive rewrites unless they are necessary and justified.

## Current Validated Stack

- Windows PowerShell
- Root path: `E:\AgenticLookingGlass`
- Ollama `0.24.0`
- Ollama API: `http://127.0.0.1:11434`
- Ollama model store: `E:\AgenticLookingGlass\models\ollama`
- Validated generation model: `llama3.1:8b-instruct-q4_K_M`
- Validated embedding model: `nomic-embed-text:latest`
- Runtime health checker: `E:\AgenticLookingGlass\runtime\check_runtime.ps1`

Known blocker: Docker Desktop is not currently installed or available in `PATH`, so Docker-backed AgenticSeek dependencies remain paused.

## Design Principles

- Unified product identity first.
- Offline-first operation.
- Windows and PowerShell are first-class.
- Inference is centralized.
- Memory is shared through contracts, not hidden inside one tool.
- Simulation and evolution are isolated until they pass evaluation gates.
- Runtime artifacts, models, logs, secrets, and generated memory stay out of GitHub.
- Third-party engines remain modular and license-aware.

## Documentation

- [Project Overview](docs/PROJECT_OVERVIEW.md)
- [Repository Structure](docs/REPO_STRUCTURE.md)
- [Roadmap](docs/ROADMAP.md)
- [Integration Policy](docs/INTEGRATION_POLICY.md)
- [Architecture Contract](ARCHITECTURE_CONTRACT.md)
- [Foundation Status](FOUNDATION_STATUS.md)
- [License Note](LICENSE_NOTE.md)

## Status

AgenticLookingGlass is in the foundation phase. The storage layout, shared environment registry, Ollama runtime baseline, health checker, and architecture contract are established. The next safe step is the dependency/control-plane phase, not application startup.
