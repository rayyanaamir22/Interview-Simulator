# Shared Plan

Utilities shared across the frontend and services. Nothing is implemented yet; the directory holds only `.gitkeep`. Layout follows `docs/architecture_draft.txt`.

Legend: `[x]` implemented · `[ ]` planned · Main plan: [../plan.md](../plan.md)

## `api_types/`
- [ ] Pydantic models for cross-service contracts (user, interview schedule, phase, status)
- [ ] Matching TypeScript interfaces for the frontend
- [ ] A single source of truth, with the other side generated if feasible

## `websocket_utils/`
- [ ] Server-side WebSocket helpers (connection manager, message envelope)
- [ ] Client-side WebSocket helper for the frontend (reconnect, typed messages)

## `ai_utils/`
- [ ] Shared AI client wrappers (LLM, STT/TTS, vision)
- [ ] Common model interfaces and helpers

## Packaging
- [ ] Make it installable/importable from each service (e.g. a local package in `pyproject.toml`)
