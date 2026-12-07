# User Service Plan

Auth gateway and user API. Stateless: it proxies to [db_service](../db_service/plan.md) through `DB_SERVICE_URL`. Port 8002, entrypoint `src.main:app`.

Legend: `[x]` implemented · `[ ]` planned · Main plan: [../../plan.md](../../plan.md)

## Endpoints
- [x] `GET /health`
- [x] `POST /auth/register`: creates the user in db_service
- [x] `POST /auth/login`: verifies credentials through db_service `/users/verify`
- [x] `POST /users/`: create user (proxy)
- [x] `GET /users/{user_id}`: fetch user (proxy)
- [ ] `PUT /users/{user_id}/preferences` (proxy to db_service)
- [ ] `POST /users/{user_id}/interactions/{interaction_id}`
- [ ] `POST /users/{user_id}/structures/{structure_id}`
- [ ] `GET /users/{user_id}/interviews`: interview history

## Auth
- [x] Password checks delegated to db_service (bcrypt)
- [ ] Issue a real JWT on login (currently returns `dummy_jwt_token`)
- [ ] Token validation (a dependency/middleware that other services can reuse)
- [ ] Token refresh and logout/revocation
- [ ] Rate limiting on auth endpoints

## Cleanup & ops
- [ ] Remove the legacy in-memory `src/user_service.py`
- [ ] Restrict CORS to known origins
- [ ] Update `README.md` (it shows port 8000 and module `src.user_service`)
- [ ] Dockerfile (currently empty)
- [ ] Tests (`tests/`)
