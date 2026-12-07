# Frontend Plan

React 18 + Vite, styled with Tailwind and antd, routed with react-router. Runs on http://localhost:5173.

Legend: `[x]` implemented · `[ ]` planned · Main plan: [../plan.md](../plan.md)

## Foundation
- [x] Vite + React app with Tailwind/PostCSS and antd
- [x] Routing: `/login`, `/signup`, `/` (setup), `/interview` (session), catch-all redirect
- [x] ESLint config
- [ ] Central API config (env-based service URLs instead of hardcoded `localhost:800x`)
- [ ] Migrate to TypeScript (only `InterviewPage.tsx` is TS so far), with a `tsconfig.json`
- [ ] Resolve the duplicate `vite.config.js` / `vite.config.ts`
- [ ] `components/common/` for shared UI components
- [ ] Replace the template `frontend/README.md` with project-specific docs

## Auth (`components/auth`, `context/AuthContext.jsx`, `services/authService.js`)
- [x] Login page
- [x] Signup page
- [x] `AuthContext` with login/register/logout
- [x] `ProtectedRoute` guarding app routes
- [x] Session persisted in `localStorage`
- [ ] Use a real JWT: attach it to requests, handle expiry and refresh
- [ ] Logout control in the main UI and a user profile view

## Interview setup (`components/interview/setup`)
- [x] Home page with a default phase lineup
- [x] `AddPhaseModal`: preset or custom phase name, duration, skippable/shortenable, color, edit an existing phase
- [x] `TimelineVisualization`: drag-to-reorder phases, insert between phases
- [x] `TimelineProgress` visualization
- [x] Start the interview through structure service `POST /api/interview/start` and navigate to the session
- [ ] Save, load, and select interview templates
- [ ] Choose interview type, role, and industry (feeds the question bank)
- [ ] Device check (camera/mic) before starting

## Interview session (`components/interview/running`)
- [x] `InterviewPage` with timer and status polling (`/api/interview/{id}/status`)
- [x] Pause, resume, and end controls
- [x] Progress display for the current phase
- [ ] Phase-change log that actually updates on transitions
- [ ] Session timeline that highlights the current and completed phases
- [ ] Manual "next phase" / skip control
- [ ] Real-time updates over WebSocket instead of polling
- [ ] Camera and microphone capture, streamed to the interaction service
- [ ] AI interviewer audio playback and transcript view
- [ ] Coding-phase editor

## Post-interview
- [ ] Feedback and results page (tone, flow, appearance, per-phase scores)
- [ ] Interview history page
- [ ] User preferences UI

## Quality
- [ ] Component and unit tests
- [ ] Error and loading states (fewer `console.log`/`console.error` paths)
