# Local Runtime Validation

**Date:** 2026-12-06 (client date, Pacific/Auckland)  
**Result:** PASS for the isolated Registry Pull Deployment.  
**Runtime:** Docker Desktop 29.9.3, Compose 5.7.0, context `desktop-linux`.

## Isolation and host preflight

- Used Compose project `voyagemind-v100-release`, dedicated database volume `voyagemind-v100-release_voyagemind_release_postgres_data`, and loopback port `127.0.0.1:4185`.
- Confirmed the project had no pre-existing containers or volumes and port 4185 had no listener before startup.
- Used a generated 32-byte PostgreSQL password in the repository's ignored `secrets/` directory. The password is not included in this closure.
- Existing Compose projects were left untouched. No global prune or volume deletion was run.
- Host snapshot before startup: 31.31 GiB RAM, 2.48 GiB available; C: 39.1 GiB free; D: 53.9 GiB free. Compose services remained healthy on this allocation.

## Deployment

The backend and frontend were pulled from Docker Hub by immutable digest and started with the official PostgreSQL 18.7 image. Final Compose status showed `postgres`, `backend`, and `frontend` healthy. Backend runtime provenance defaulted to the SHA attached to both application image labels: `43c71711281d2bfcd38fb93eb9ca77c3cbf37938`.

Verified:

- `docker compose config --quiet`.
- `GET /api/health` returned `healthy` with `postgresql`.
- `GET /THIRD_PARTY_NOTICES.txt` returned HTTP 200 and the expected VoyageMind title (363,581 bytes).
- `GET /api/trips` and `POST /api/trips` succeeded.
- A synthetic Auckland–Rotorua trip remained readable after a backend restart and a PostgreSQL restart; the dedicated database volume was retained.
- The full local Playwright Chromium journey passed against the pulled images. It covered trip creation and planning, tool calls and persisted SSE, itinerary and independent constraint checks, map rendering, revision/replanning, infeasible-plan explanation, saved places, memory/preferences, offline evaluations, research screens, mobile layout, and zero browser console errors.
- The browser journey used `FIXTURE_MODEL`; live model calls: 0; local model cost: USD 0.

## Persistence limits

The local deployment explicitly tested a trip row after backend and PostgreSQL restarts. The browser journey also wrote and read revisions, preferences, memories, saved places, and evaluations while the stack was running. A local full-stack stop/start and restart checks for each of those other record types were not performed. Hosted CI separately verified PostgreSQL-backed trip, revision, itinerary, infeasible-plan explanation, and run state after restarting the API.

## Evidence

- `evidence/runtime-validation/registry-pull-deployment.json`
- `evidence/runtime-validation/browser-e2e-result.json`
- `evidence/runtime-validation/browser-e2e-v100/e2e-state.json`
- `screenshots/registry-pull-v1.0.0/` (21 screenshots)
- Main CI run for the provenance Compose change: https://github.com/miku-wwl/voyage-mind/actions/runs/47676327509 (final result recorded in `VALIDATION_RESULTS.md`).