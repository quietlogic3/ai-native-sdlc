# Static todos app, built to learn an AI-native SDLC

No backend. Nothing on the site may send user data anywhere.

## Commands
- Check everything: `npm run verify` (lint, typecheck, unit, build, e2e). Run it before calling work done.
- Faster loop: `npm run verify:quick`
- One unit test: `npx vitest run tests/<file>.test.ts`
- e2e runs against the built site, so run `npm run build` first. First time: `npx playwright install chromium`
- Fix formatting: `npm run format`

## How work flows
- Each change has a folder `docs/changes/NNN-name/` holding `intent.md`, `spec.md`, `plan.md`.
- The procedure for each stage is in `sdlc/stages/`. Start a stage only when the owner asks.
- Read `sdlc/design-constraints.md` before writing a spec or plan, or changing the UI.
- Don't write code for a change until the owner has approved its plan.
- Work on a branch (`feat/*`, `fix/*`, `chore/*`). `main` only changes through a pull request the owner merges.
- For a bug: commit a failing test on a `fix/*` branch first, then fix the code.
- The PR body carries evidence: the commands run, their output, and a screenshot for UI changes.

## Code
- Render user-entered text with `textContent`, never `innerHTML`.
- Keep state and storage logic free of DOM access so it can be unit tested.

## Deploy
- A merge to `main` builds, then waits for the owner's approval of the `production` environment.
- The site is served under `/ai-native-sdlc/` until a domain is chosen (`BASE_PATH` in `vite.config.ts`).

## Gotchas
- TypeScript stays on 6.x: typescript-eslint does not support 7 yet.

## Lessons
- When a mistake happens twice, add it to `docs/lessons.md`, and here if it applies to every session.
