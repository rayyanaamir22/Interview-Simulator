# Interaction Service Plan

The AI interviewer: manages the live conversation, processes speech, and analyzes the candidate's responses across several modalities. Port 8004, entrypoint `src.main:app`.

Legend: `[x]` implemented · `[ ]` planned · Main plan: [../../plan.md](../../plan.md)

## Foundation
- [x] FastAPI app with CORS
- [x] `GET /health`
- [ ] Config and env loading (API keys, model settings)

## Speech processing
- [ ] Speech-to-text (Google Cloud STT per the architecture doc)
- [ ] Text-to-speech for the interviewer voice
- [ ] Voice activity detection / turn-taking

## Conversation management
- [ ] Phase-aware interview flow (reads the current phase from structure_service)
- [ ] Response and follow-up question generation (the docs name DialoGPT; revisit the model choice)
- [ ] Question selection from the structure_service question bank
- [ ] Conversation context and memory per session
- [ ] Coding-phase support (problem prompts, code review agent)

## Analysis
- [ ] Text sentiment (the docs name DistilBERT; revisit)
- [ ] Facial expression analysis (DeepFace), or split it into a `sentiment_service`
- [ ] Combined sentiment scoring
- [ ] Tone, pacing, and filler-word metrics

## API
- [ ] `ws /ws/interview`: main interview channel (audio/video in, AI audio/text out)
- [ ] `ws /ws/feedback`: real-time feedback channel
- [ ] `POST /api/v1/interview/start`
- [ ] `POST /api/v1/interview/end`
- [ ] `GET /api/v1/interview/{session_id}/status`
- [ ] `POST /api/v1/interview/{session_id}/feedback`

## Feedback & output
- [ ] Per-phase evaluation and checklist tracking
- [ ] Post-interview feedback report and summary
- [ ] Persist transcripts and results through db_service

## Ops
- [ ] Prometheus `/metrics` and structured logging
- [ ] Redis for session caching
- [ ] Dockerfile (currently empty)
- [ ] Tests
