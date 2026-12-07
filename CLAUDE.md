# CLAUDE.md

Guidance for Claude Code when working in this repository.

## Project
Interview-Simulator is an AI-powered job interview simulator. A React (Vite) frontend talks to Python FastAPI microservices. The roadmap is in [plan.md](plan.md), and each major directory has its own `plan.md`.

## Layout
```
frontend/                  React 18 + Vite + Tailwind + antd (mostly JSX; new code in TS)
services/
  structure_service/       Interview schedule, phase timing, pause/resume (port 8001)
  user_service/            Auth + user API, proxies to db_service (port 8002)
  db_service/              SQLAlchemy persistence, SQLite by default (port 8003)
  interaction_service/     AI interviewer — currently a skeleton (port 8004)
shared/                    Shared types/utilities (empty, planned)
infrastructure/            docker-compose, nginx, .env.example (empty, planned)
docs/                      architecture.md (draft design), api.md (empty)
tests/                     End-to-end tests (empty, planned)
```

## Running
```bash
python3 -m venv proto-env          # once
./install_dependencies.sh          # once / when deps change
./quick_start.sh                   # opens one macOS Terminal window per service
pkill -f "uvicorn|npm run dev"     # stop everything
```
Run a single service by hand from its directory:
```bash
cd services/<name> && PYTHONPATH=$(pwd) uvicorn src.main:app --port <port> --reload
```
Frontend: `cd frontend && npm run dev` (http://localhost:5173). Lint: `npm run lint`.

## Conventions
- Every service is a FastAPI app exposed as `src.main:app` (structure_service: `src/main.py` imports `app` from `src/api.py`; the logic is in `src/structure_service.py`).
- Services talk over HTTP. user_service → db_service through `DB_SERVICE_URL` (default `http://localhost:8003`).
- The frontend calls the structure service (8001) and user service (8002) directly, using hardcoded URLs in components and `src/services/authService.js`.
- Frontend components live under `src/components/{auth,interview/setup,interview/running}`. Write new components in TypeScript.

## Gotchas
- The ports and module paths in `README.md` and the service READMEs can be stale. `quick_start.sh` is the source of truth.
- The service READMEs describe the *target* API, and many of those endpoints don't exist yet. Check the code or the service's `plan.md`.
- `services/user_service/src/user_service.py` is a legacy in-memory version. The live app is `src/main.py`.
- Pydantic versions differ: v1 in user_service and db_service, v2 in structure_service.
- Structure service state is in-memory, so restarting it drops active interviews.

## Workflow
- Before starting work, read the relevant `plan.md`.
- When you finish a deliverable, tick its box in the directory's `plan.md` (and in the root `plan.md` if it's a milestone). Add new items as scope is discovered.
