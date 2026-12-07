# DB Service Plan

Persistence layer built on SQLAlchemy. Defaults to SQLite (`users.db`); set `DATABASE_URL` to override (e.g. PostgreSQL). Port 8003, entrypoint `src.main:app`.

Legend: `[x]` implemented · `[ ]` planned · Main plan: [../../plan.md](../../plan.md)

## Schema
- [x] `users` table: id, username, email, hashed_password, preferences (JSON), created_interactions (JSON), created_structures (JSON)
- [x] Tables auto-created on startup
- [ ] `interview_sessions` table (schedule, timestamps, status, owner)
- [ ] `interview_results` / feedback table
- [ ] Templates and question bank tables (for structure_service)
- [ ] Migrations with Alembic

## Endpoints
- [x] `GET /health`
- [x] `POST /users/`: create a user with a bcrypt-hashed password; rejects duplicate email
- [x] `GET /users/{user_id}`
- [x] `POST /users/verify`: credential check, returns `user_id`
- [x] `PUT /users/{user_id}/preferences`
- [ ] `POST /users/{user_id}/interactions/{interaction_id}` (in README, not implemented)
- [ ] `POST /users/{user_id}/structures/{structure_id}` (in README, not implemented)
- [ ] Interview session and result CRUD

## Ops & cleanup
- [ ] Fix preferences updates so they persist (in-place mutation of a JSON column isn't tracked by SQLAlchemy)
- [ ] Rejects duplicate username with a clear error (currently only the email is checked up front)
- [ ] Stop tracking `users.db` in git
- [ ] PostgreSQL via docker-compose
- [ ] Restrict CORS; this service shouldn't be exposed publicly
- [ ] Update `README.md` (port and module path are stale; `hashed_password` is missing from the schema)
- [ ] Dockerfile
- [ ] Tests
