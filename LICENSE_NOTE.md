# License Note

This repository is intended to coordinate multiple upstream projects under a modular AgenticLookingGlass architecture. It should avoid blending upstream code into a single derivative work unless each license has been reviewed for compatibility.

This note is not legal advice. It is an engineering risk note for source-control and architecture planning.

## GPL Concerns

AgenticSeek has GPL-family licensing concerns that must be reviewed before copying, modifying, or redistributing its source as part of this repository.

Recommended handling:

- Keep AgenticSeek as a separate upstream project directory or submodule-style dependency.
- Prefer configuration, launch scripts, and API integration over direct code mixing.
- If AgenticSeek code is modified, track those changes clearly and review redistribution obligations before publishing.

## AGPL Concerns

MiroFish has AGPL-family concerns. AGPL obligations can be triggered by network-accessible modified software, not only by binary redistribution.

Recommended handling:

- Keep MiroFish isolated as its own service or lab module.
- Avoid importing AGPL code into permissively licensed orchestration code.
- If the service is modified and exposed over a network, review source-availability obligations before publishing or deploying.

## MIT-Compatible Components

MIT-compatible or permissive components are generally easier to integrate into orchestration scripts and local tooling, but each upstream project should still be verified before vendoring code.

Recommended handling:

- Track original licenses and notices.
- Prefer thin adapters and service contracts.
- Avoid assuming license compatibility from runtime compatibility.

## Root Repository Recommendation

Keep AgenticLookingGlass modular:

- Root repo: architecture contracts, documentation, environment registry, health checks, launch scripts, and orchestration glue.
- Upstream projects: kept as separate directories, forks, or submodules with their own licenses intact.
- Generated artifacts: excluded from GitHub.
- Model weights and private runtime data: never committed.

This structure reduces license entanglement while preserving the ability to orchestrate the full platform locally.
