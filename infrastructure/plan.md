# Infrastructure Plan

Deployment and local-dev infrastructure. `docker-compose.yml`, `nginx.conf`, and `.env.example` are all empty placeholders, and so are the per-service Dockerfiles.

Legend: `[x]` implemented · `[ ]` planned · Main plan: [../plan.md](../plan.md)

## Local development
- [x] `quick_start.sh` / `install_dependencies.sh` (repo root, macOS Terminal-based)
- [ ] Dockerfile for each service (structure, user, db, interaction) and the frontend
- [ ] `docker-compose.yml` with all services plus PostgreSQL and Redis
- [ ] `.env.example` covering every service variable (`DATABASE_URL`, `DB_SERVICE_URL`, API keys, ports)
- [ ] Hot reload inside containers
- [ ] Cross-platform start script (not just macOS)

## Networking
- [ ] `nginx.conf` reverse proxy routing `/api/*` and `/ws/*` to the services
- [ ] Single origin for the frontend, so CORS can be tightened
- [ ] SSL/TLS termination

## Production
- [ ] Container orchestration and scaling strategy
- [ ] Monitoring and logging (Prometheus, structured logs)
- [ ] Backups and recovery for the database
- [ ] CI pipeline (lint, tests, image builds)
