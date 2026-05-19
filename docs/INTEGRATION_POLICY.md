# Integration Policy

AgenticLookingGlass should integrate third-party systems as modular engines, not absorb them into an indistinct codebase.

## Modular Engines

Third-party engines should remain behind clear boundaries:

- APIs
- adapters
- launch scripts
- config contracts
- documented ports and storage paths

The platform should be able to replace an engine without rewriting the whole environment.

## Avoid Hard Forks Unless Necessary

Hard forks increase maintenance cost and license complexity. Prefer:

- upstream-compatible configuration
- small adapter layers
- wrapper scripts
- patch files with clear intent
- documented local changes

Fork or deeply modify an engine only when the platform cannot meet its goals through normal integration.

## Adapters Over Invasive Rewrites

AgenticLookingGlass should own the orchestration contract. Engines should keep their internal design unless a targeted change is required.

Preferred integration sequence:

1. configure
2. wrap
3. adapt
4. patch
5. fork only as a last resort

## License Respect

Each upstream engine keeps its own license obligations.

- GPL-family components should not be casually mixed into permissive root platform code.
- AGPL-family components require special care when modified and exposed over a network.
- MIT-compatible components are easier to integrate, but still require notice and attribution checks.
- License review is required before publishing modified upstream code.

## Runtime Artifacts Excluded

The repository should not include:

- model weights or blobs
- local databases
- logs
- backups
- vector stores
- session memory
- generated workspaces
- Docker volumes
- experiment outputs
- secrets or machine-local `.env` files

## Public Presentation Standard

The public repository should present AgenticLookingGlass as the product.

The front page should describe the operating environment, architecture, safety model, current status, and roadmap. Upstream engines should appear as implementation choices within the engine layer, not as the identity of the repository.
