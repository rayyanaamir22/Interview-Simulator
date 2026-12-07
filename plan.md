# Interview-Simulator — Main Plan

AI-powered job interview simulation that gives personalized feedback on conversational flow, tone, appearance, and more.

This is the top-level roadmap. Each major directory has its own `plan.md` with detailed deliverables:

- [frontend/plan.md](frontend/plan.md): React UI
- [services/user_service/plan.md](services/user_service/plan.md): auth gateway and user API
- [services/db_service/plan.md](services/db_service/plan.md): persistence
- [services/structure_service/plan.md](services/structure_service/plan.md): interview phases, timing, templates
- [services/interaction_service/plan.md](services/interaction_service/plan.md): AI conversation, speech, sentiment
- [infrastructure/plan.md](infrastructure/plan.md): Docker, nginx, env, deployment
- [shared/plan.md](shared/plan.md): shared types and utilities

Legend: `[x]` implemented · `[ ]` planned

## Architecture

The system is built as microservices. A React + Vite frontend talks over HTTP to Python FastAPI services. See [docs/architecture.md](docs/architecture.md) for the full draft design.

| Component | Port | Entrypoint | Role |
|---|---|---|---|
| Frontend | 5173 | `npm run dev` | Setup UI, live interview session |
| Structure Service | 8001 | `src.main:app` | Interview schedule, phase timing, pause/resume |
| User Service | 8002 | `src.main:app` | Auth (register/login), user API; proxies to DB service |
| DB Service | 8003 | `src.main:app` | SQLAlchemy persistence (SQLite default) |
| Interaction Service | 8004 | `src.main:app` | AI interviewer: STT/TTS, conversation, sentiment (skeleton) |

Ports come from `quick_start.sh`, which is the source of truth.

### Data flow (target)
1. The user configures interview phases and starts an interview.
2. The frontend opens a WebSocket connection.
3. The Interaction Service processes speech and text.
4. The AI generates responses, guided by the current phase from the Structure Service.
5. Results and feedback stream back to the user.

## Milestones

### Foundation
- [x] Monorepo scaffold (frontend, services, infrastructure, docs, shared, tests)
- [x] `install_dependencies.sh` and `quick_start.sh` (macOS Terminal launcher)
- [x] FastAPI skeleton with `/health` for every service

### Auth & users
- [x] Register and login through User Service → DB Service, with bcrypt hashing
- [x] Frontend login/signup with protected routes
- [ ] Real JWT issuance and validation (currently `dummy_jwt_token`)
- [ ] User preferences, interaction history, and saved structures end to end

### Interview setup & session
- [x] Interview setup UI: custom phases, add/edit modal, drag-to-reorder timeline
- [x] Start an interview with custom phases (Structure Service)
- [x] Session page: timer, pause/resume/end, status polling
- [ ] Live phase transitions reflected in the session UI (phase log doesn't update yet)
- [ ] Manual skip/next phase, and skippable/shortenable rules enforced
- [ ] Persisted interview sessions and results

### AI interviewer (Interaction Service)
- [ ] Speech-to-text and text-to-speech
- [ ] Conversation engine (phase-aware question flow, response generation)
- [ ] Multi-modal sentiment analysis (text + facial expression)
- [ ] Real-time WebSocket interview and feedback channels
- [ ] Post-interview feedback and summary report
- [ ] Facial sentiment as its own service (`sentiment_service`, per `docs/architecture_draft.txt`)

### Templates & content (Structure Service)
- [ ] Interview templates (CRUD, versioning, validation)
- [ ] Question bank (categories, difficulty, industry-specific)
- [ ] Scoring rubrics and feedback templates

### Shared, infra & quality
- [ ] Shared API types (TS + Pydantic), WebSocket utilities, AI helpers
- [ ] Dockerfiles, docker-compose (Postgres, Redis), nginx reverse proxy
- [ ] Unit tests per service and end-to-end tests (`tests/`)
- [ ] Security: real auth, restricted CORS, rate limiting, input validation, TLS
- [ ] Deployment: orchestration, scaling, monitoring/logging, backups
- [ ] API documentation (`docs/api.md` is empty)

### Future
- [ ] Rewrite some microservices in more robust languages (Rust, Go, etc.)
- [ ] Additional interview types and enhanced AI models
- [ ] Extended analytics on interview performance
