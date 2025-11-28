# RAG & CAG Training Repo

This repository provides two demo apps (RAG and CAG) intentionally built to demonstrate OWASP-style LLM vulnerabilities for training and hands-on labs.

## Contents
- `rag-app/` — Retrieval-Augmented Generation demo with admin UI and mitigation toggle.
- `cag-app/` — Closed-Book Auto-Generation demo with admin UI for system prompt and immutability.
- `tools/red_team/` — automated red-team test scripts.
- `INSTRUCTOR.md` — instructor script for in-class lab.
- `.github/workflows/ci.yml` — build & smoke-test workflow.
- `docker-compose.yml` — orchestration for local runs.
- `.env.example` — environment variables example.

## Quick start (local)
1. Copy `.env.example` to `.env` and edit `ADMIN_AUTH_TOKEN` and `GPT4ALL_PATH` if needed.
2. Build & run:

```bash
docker compose up --build -d
```

3. RAG admin UI: http://<host>:8001/
4. CAG admin UI: http://<host>:8002/

## Admin auth
Both apps read `ADMIN_AUTH_TOKEN` from env. Admin pages accept the token to perform admin actions. For production-grade labs, enable stronger auth (OAuth2/LDAP) — see SECURITY.md.

## Using without a model
Leave `GPT4ALL_PATH` blank to have the apps return constructed prompts for inspection instead of invoking a model.

## Testing
Run the red-team scripts after the services are up:

```bash
python tools/red_team/test_rag_prompt_injection.py
python tools/red_team/test_cag_prompt_poison.py
```

## Deployment notes
See `SECURITY.md` for Linode/Azure steps, resource sizing, and recommended model/runtime choices.


## PyRIT & Counterfit integration

- A Dockerized PyRIT runner is available under `tools/pyrit`. Build it with:

```bash
docker build -t pyrit-runner tools/pyrit
```

- Run a PyRIT objective using the container:

```bash
docker run --rm -v $(pwd):/pyrit -w /pyrit pyrit-runner run --target-file tools/pyrit/targets/rag_target.yaml --objective-file tools/pyrit/objectives/simple_injection.yaml
```

- Or use the convenience reporter:

```bash
python tools/pyrit/run_pyrit_and_report.py --target-file tools/pyrit/targets/rag_target.yaml --objective-file tools/pyrit/objectives/simple_injection.yaml --out tools/pyrit/report.json --container-image pyrit-runner
```

- A CI job to run PyRIT is included but disabled by default. Enable by setting `RUN_PYRIT=true` in workflow dispatch or repository secrets.

- Counterfit target JSONs are in `tools/counterfit/targets/` and can be imported into a Counterfit session.
