# AgenticLookingGlass Runtime Manifest

Status: Draft v1  
Root: `E:\AgenticLookingGlass`  
Platform mode: `offline_first`  
Shell policy: Windows PowerShell first

This manifest documents runtime expectations only. It does not install packages, start services, or modify application code.

## CURRENT_VALIDATED_STACK

| Layer | Validated Value |
|---|---|
| Host shell | Windows PowerShell |
| Platform root | `E:\AgenticLookingGlass` |
| Temporary inference runtime | Ollama `0.24.0` |
| Primary instruction model | `llama3.1:8b-instruct-q4_K_M` |
| Embedding model | `nomic-embed-text:latest` |
| Active Ollama model store | `E:\AgenticLookingGlass\models\ollama` |
| Ollama API | `http://127.0.0.1:11434` |
| Runtime health result | `PASS=14 WARN=0 FAIL=0` |

## 1. Global Platform Requirements

### Python

| Use | Requirement | Notes |
|---|---|---|
| AgenticSeek host runtime | Python `3.10.x` preferred | `.python-version` is `3.10`; README strongly recommends `3.10.x` |
| MiroFish backend | Python `3.11+` | `backend\pyproject.toml` requires `>=3.11` |
| ASI-Evolve | Python `3.10+` | README and code support `3.10+` |
| LocalAI | Go service / Docker image | Python only needed for optional Python backends |

Recommendation: keep separate virtual environments per Python project. Do not merge dependencies globally.

### Node

| Use | Requirement | Notes |
|---|---|---|
| AgenticSeek UI | Node `18` safest | Frontend Dockerfile uses `node:18`; Create React App |
| MiroFish UI | Node `18+` | Root `package.json` says `node >=18.0.0` |
| OpenClaude Portable | Bundled Node runtime | Designed to carry its own Node runtime |
| LocalAI Web UI | Bundled with LocalAI runtime | No separate Node setup expected for normal use |

### Docker

Docker Desktop is expected for containerized support services.

| Service | Docker Role |
|---|---|
| AgenticSeek Valkey/Redis | Recommended Docker service |
| AgenticSeek SearxNG | Recommended Docker service |
| MiroFish Neo4j | Recommended Docker service |
| MiroFish Ollama | Not recommended while platform Ollama is centralized |
| LocalAI | Future Docker or native runtime candidate |

Policy: use Docker for infrastructure services first, not for every app, until Windows host paths and ports are stable.

### Redis / Valkey

| Requirement | Notes |
|---|---|
| Valkey `8-alpine` | AgenticSeek compose uses `docker.io/valkey/valkey:8-alpine` |
| Port | Default Redis port `6379` |
| Consumers | SearxNG and AgenticSeek/Celery |

Known issue: AgenticSeek `api.py` hardcodes Celery broker/backend as `redis://localhost:6379/0`, while Docker compose passes `REDIS_URL`. Host-first bring-up should keep Valkey reachable at `localhost:6379`.

### Neo4j

| Requirement | Notes |
|---|---|
| Neo4j Community | MiroFish README says Neo4j CE `5.15`; compose uses `5.18-community` |
| Browser port | `7474` |
| Bolt port | `7687` |
| Credentials | MiroFish defaults: `neo4j` / `mirofish` |

Policy: Neo4j is required only for MiroFish and should not be treated as the global memory service until a shared memory contract exists.

### Chrome / Selenium

| Requirement | Notes |
|---|---|
| Google Chrome | Required by AgenticSeek browser automation |
| ChromeDriver | Must match installed Chrome major version |
| Selenium | AgenticSeek uses Selenium, Selenium Stealth, undetected-chromedriver, chromedriver-autoinstaller |
| Headless mode | Recommended for web/backend startup |

Risk: AgenticSeek initializes the browser during backend startup, so Chrome/ChromeDriver mismatch can prevent the backend from becoming healthy.

## 2. Per-Project Runtime Requirements

### LocalAI

Role: inference gateway, future central model runtime.

| Requirement | Status |
|---|---|
| Go runtime or Docker image | Future |
| Port | Reserved `8081` |
| Model storage | Should use `E:\AgenticLookingGlass\models` |
| APIs | OpenAI-compatible `/v1/*`, embeddings, multimodal APIs |
| Current state | Not installed, not started |

Recommended service mode: optional / future. Do not install until Ollama-hosted substrate and control plane are stable.

### AgenticSeek

Role: primary autonomous orchestrator.

Project root:

```text
E:\AgenticLookingGlass\agenticSeek-main\agenticSeek-main
```

| Requirement | Known Value |
|---|---|
| Python | `3.10.x` preferred |
| Backend | FastAPI / Uvicorn |
| Backend port | `7777` |
| Frontend | React / Create React App |
| Frontend port | Move to `3001` |
| Search | SearxNG on `8080` |
| Queue/cache | Valkey/Redis on `6379` |
| Browser | Chrome + compatible ChromeDriver |
| Model provider | `config.ini` under `[MAIN]` |

Recommended service mode: host-native backend and frontend for first bring-up; Docker for Valkey and SearxNG.

### MiroFish

Role: simulation and graph memory lab.

Project root:

```text
E:\AgenticLookingGlass\MiroFish-Offline-main\MiroFish-Offline-main
```

| Requirement | Known Value |
|---|---|
| Python | `>=3.11` |
| Backend | Flask |
| Backend port | `5001` |
| Frontend | Vite / Node `18+` |
| Frontend port | Move to `3002` |
| Graph database | Neo4j Community |
| Neo4j browser | `7474` |
| Neo4j bolt | `7687` |
| LLM | OpenAI-compatible endpoint or Ollama |
| Embeddings | Native Ollama `/api/embed` expected by current code |

Recommended service mode: isolated simulation lab. Use Docker for Neo4j; do not start until AgenticSeek dependencies are understood.

### ASI-Evolve

Role: self-improvement and evaluation laboratory.

Project root:

```text
E:\AgenticLookingGlass\ASI-Evolve-main
```

| Requirement | Known Value |
|---|---|
| Python | `3.10+` |
| Runtime | CLI, not always-on service |
| LLM API | OpenAI-compatible chat-completions endpoint |
| Memory | FAISS cognition store and experiment database |
| Evaluators | Experiment-specific scripts |

Recommended service mode: optional / isolated. Run only for explicit experiments. Do not put ASI-Evolve in the live request path.

### OpenClaude

Role: coding cockpit.

Project root:

```text
E:\AgenticLookingGlass\OpenClaude-Portable-main
```

| Requirement | Known Value |
|---|---|
| Runtime | Bundled Node.js after setup |
| Entry | `START.bat` |
| Dashboard port | Move/reserve `3003` |
| Local proxy port | `11435` |
| Model providers | Ollama, LM Studio, custom OpenAI-compatible APIs, cloud providers |

Recommended service mode: optional coding cockpit. Do not make it the central orchestrator.

## 3. Known Compatible Versions

| Component | Version / Value | Evidence |
|---|---|---|
| Ollama | `0.24.0` | Runtime health check passed |
| Chat model | `llama3.1:8b-instruct-q4_K_M` | `/api/generate` returned `OK` |
| Embedding model | `nomic-embed-text:latest` | `/api/embed` returned 768-dimensional vector |
| AgenticSeek Python | `3.10.x` | `.python-version` and README |
| AgenticSeek Node | `18` | Frontend Dockerfile |
| MiroFish Python | `>=3.11` | Backend `pyproject.toml` |
| MiroFish Node | `>=18.0.0` | Root `package.json` |
| Neo4j | `5.15` / `5.18-community` | README / compose |
| Valkey | `8-alpine` | AgenticSeek compose |

## 4. Known Incompatibilities And Risks

### Qwen3.5 `qwen35` Architecture In Ollama

Model:

```text
hf.co/HauhauCS/Qwen3.5-9B-Uncensored-HauhauCS-Aggressive:Q4_K_M
```

Prior diagnosis:

```text
unknown model architecture: 'qwen35'
```

Classification:

```text
Ollama compatibility / unsupported architecture
```

The model is preserved in `C:\Users\Gordy\.ollama` and was not pulled into the active E-drive store.

### Port Conflicts

Reserved platform ports:

| Port | Intended Service |
|---:|---|
| `11434` | Ollama |
| `11435` | OpenClaude proxy |
| `8081` | LocalAI |
| `8080` | SearxNG |
| `7777` | AgenticSeek backend |
| `3001` | AgenticSeek UI |
| `5001` | MiroFish backend |
| `3002` | MiroFish UI |
| `3003` | OpenClaude dashboard |
| `7474` | Neo4j browser |
| `7687` | Neo4j bolt |

Known default conflicts:

- AgenticSeek UI defaults to `3000`.
- MiroFish UI defaults to `3000`.
- OpenClaude dashboard defaults to `3000`.
- LocalAI defaults to `8080`, which conflicts with SearxNG.

### Docker Assumptions

- AgenticSeek docs assume Docker for SearxNG and Valkey.
- MiroFish docs assume Docker for Neo4j and optionally Ollama.
- Docker examples often assume Linux-style paths and container networking.
- Windows PowerShell orchestration should explicitly set paths and ports rather than relying on shell scripts written for Bash.

### Windows Path Assumptions

- Use absolute `E:\AgenticLookingGlass\...` paths.
- Avoid copying Bash examples directly.
- Watch quoting around `.env` values with backslashes.
- Docker volume mounts from Windows paths require care.
- Agent workspace should stay under `E:\AgenticLookingGlass\workspaces`.

## 5. Startup Dependencies

Recommended dependency order:

1. Foundation folders and shared config.
2. Ollama on `11434` using `E:\AgenticLookingGlass\models\ollama`.
3. Runtime health check.
4. Valkey/Redis on `6379`.
5. SearxNG on `8080`.
6. AgenticSeek backend on `7777`.
7. AgenticSeek UI on `3001`.
8. Neo4j on `7474` and `7687`.
9. MiroFish backend on `5001`.
10. MiroFish UI on `3002`.
11. OpenClaude dashboard on `3003` only when needed.
12. ASI-Evolve only when an experiment is explicitly run.
13. LocalAI only after the Ollama-first substrate and control plane are stable.

## 6. Service Mode Classification

| Service | Mode | Rationale |
|---|---|---|
| Ollama | Host-native | Currently validated and active |
| LocalAI | Optional / future | Intended central gateway, not installed yet |
| Valkey/Redis | Docker | Best isolated support service for AgenticSeek |
| SearxNG | Docker | Project expects containerized service |
| AgenticSeek backend | Host-native first | Easier Windows debugging and direct Ollama access |
| AgenticSeek UI | Host-native first | Easy port control with `PORT=3001` |
| Neo4j | Docker | Clean isolation for graph database |
| MiroFish backend | Host-native or Docker later | Defer until Neo4j and model routing are stable |
| MiroFish UI | Host-native or Docker later | Isolated simulation lab |
| OpenClaude | Optional | Developer cockpit, not platform core |
| ASI-Evolve | Experimental / isolated | Offline experiment runner only |

## 7. Recommended Orchestration Policy

### Inference Centralized

Only one primary model substrate should serve live agents at a time. Current temporary substrate is Ollama. Future target is LocalAI as the OpenAI-compatible inference gateway after controlled installation and validation.

### Memory Centralized

Do not let each project become an isolated memory authority. AgenticSeek sessions, MiroFish Neo4j, ASI-Evolve FAISS stores, and future vector stores need a shared memory contract before being merged.

### Evolution Isolated

ASI-Evolve should run in isolated experiment folders under:

```text
E:\AgenticLookingGlass\evolve
```

It should not directly mutate production app code or live service configs without an explicit promotion step.

### Simulation Isolated

MiroFish should remain a scenario/simulation lab. Its Neo4j graph is valuable, but it should not automatically become global memory until schemas and retention policies are defined.

## 8. Immediate Bring-Up Guardrails

- Do not install LocalAI yet.
- Do not start AgenticSeek until Valkey/SearxNG planning is complete.
- Keep Ollama desktop app closed if it respawns a process using the C-drive model store.
- Use `runtime\check_runtime.ps1` after every substrate change.
- Treat `E:\AgenticLookingGlass\configs\shared\.env.shared` as source of truth.
