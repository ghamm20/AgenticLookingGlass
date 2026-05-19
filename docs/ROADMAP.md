# Roadmap

## Phase 1: Foundation

Establish the product contract.

- Root standard: `E:\AgenticLookingGlass`
- Shared folder layout
- Shared environment registry
- Runtime health checker
- Foundation snapshot
- Source-control hygiene
- Product-facing documentation

## Phase 2: Inference

Stabilize local model execution.

- Keep Ollama as the temporary primary inference substrate.
- Preserve models under `E:\AgenticLookingGlass\models\ollama`.
- Maintain validated model baselines.
- Evaluate LocalAI later as the inference gateway.
- Add a model router before multiple model servers compete for ownership.

## Phase 3: Orchestration

Bring up the primary autonomous operator engine.

- Resolve Docker Desktop blocker.
- Start only SearxNG and Valkey/Redis first.
- Configure AgenticSeek for the validated Ollama model.
- Keep backend and UI ports aligned with the platform contract.
- Add operator permissions before enabling broader autonomy.

## Phase 4: Memory

Create shared memory that all engines can use.

- Define session memory.
- Define vector memory.
- Define graph memory.
- Define lineage memory.
- Keep memory adapters modular.
- Prevent individual engines from becoming isolated memory islands.

## Phase 5: Simulation

Bring simulation online as a controlled lab.

- Isolate MiroFish under the simulation engine role.
- Connect graph memory only through explicit contracts.
- Use simulations to test workflows before real workspace actions.
- Keep simulation outputs separate from stable platform memory.

## Phase 6: Evolution

Enable self-improvement only behind gates.

- Run ASI-Evolve only when experiments are explicitly started.
- Snapshot inputs and outputs.
- Evaluate candidate improvements before promotion.
- Store lineage for each experiment.
- Keep failed or exploratory mutations out of stable runtime.

## Phase 7: Control Plane

Build the operating layer.

- PowerShell start, stop, status, and restart scripts.
- Port validation.
- Service health checks.
- Backup and restore routines.
- Audit log.
- Permission policy.
- Model router.
- Event bus.

## Phase 8: Autonomous Workflows

Enable bounded multi-agent workflows.

- Define workflow permissions.
- Route tasks across operator, coding, memory, simulation, and evaluation layers.
- Require evaluation for high-impact changes.
- Keep human approval for installs, deletions, external publishing, and irreversible actions.
- Preserve rollback paths.
