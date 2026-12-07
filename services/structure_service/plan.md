# Structure Service Plan

Owns the interview structure: phase schedules, timing, transitions, and pause/resume. It will also own templates and the question bank. Port 8001, entrypoint `src.main:app` (`src/api.py` holds the routes; `src/structure_service.py` holds the logic).

Legend: `[x]` implemented · `[ ]` planned · Main plan: [../../plan.md](../../plan.md)

## Core timing engine (`InterviewStructureService`)
- [x] Default 75-minute schedule (introduction, behavioral, technical, coding, closing)
- [x] Custom schedules with arbitrary phase names
- [x] Per-phase start and end times computed when the interview starts
- [x] Background monitor task that auto-advances phases
- [x] Pause and resume tracking
- [x] Current-phase progress (elapsed, total, percentage)
- [x] Time warnings (running late / almost done)
- [x] Time-impact calculation on phase completion
- [ ] Apply pause duration to phase end times (`total_pause_duration` is tracked but unused)
- [ ] Honor `is_skippable` / `is_shortenable` (`create_schedule` currently drops them)
- [ ] Real phase-transition callback (the API passes a sync `print` lambda that the service `await`s; see the TODO in `api.py`)
- [ ] Clean up finished interviews (state grows unbounded)
- [ ] Persist sessions (currently in-memory only)

## API
- [x] `POST /api/interview/start`
- [x] `GET /api/interview/{id}/status`
- [x] `POST /api/interview/{id}/pause`
- [x] `POST /api/interview/{id}/resume`
- [ ] `POST /api/interview/{id}/next`: manual or forced phase transition
- [ ] `POST /api/interview/{id}/end`
- [ ] `GET /api/interview/{id}/warnings`
- [ ] `GET /health`
- [ ] WebSocket or server-sent events for phase-transition events
- [ ] Tie interview IDs to users (currently timestamp-based)

## Templates & question bank (from README / architecture.md)
- [ ] Template CRUD (`/api/v1/templates`)
- [ ] Template versioning and validation
- [ ] Question bank CRUD (`/api/v1/questions`) with categories, tags, and difficulty
- [ ] Industry-specific questions
- [ ] Interview configuration CRUD (`/api/v1/configurations`)
- [ ] Scoring criteria and feedback templates
- [ ] Question selection per phase (exposed to interaction_service)

## Ops
- [ ] Update `README.md` (the documented endpoints aren't implemented; port is stale)
- [ ] Dockerfile
- [ ] Tests for the timing engine and API
