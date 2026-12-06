# Frontend Visual QA

## Evidence source

Screenshots were captured by the successful real Chromium CI journey for application source `43c71711281d2bfcd38fb93eb9ca77c3cbf37938`, run `47671663579`. The CI environment uses an isolated database and synthetic fixtures. These are interface and workflow screenshots, not real traveler data or quality evidence.

The `screenshots/main-43c7171/` folder contains overview, trip creation, persisted trip/revision, infeasible-plan explanation, agent activity, evaluation, memory, demonstrations, workspace settings, and research dashboard images for desktop and mobile layouts. `e2e-state.json` records the generated trip/run identifiers for that isolated browser journey.

## Reviewed views

- **Product overview:** clear trip creation entry point, saved trip, recent agent run, and visible `FIXTURE_MODEL` / `SIMULATED_DATA` disclosure.
- **Research dashboard:** displays recorded-run counts, comparable-strategy readiness, missing model usage as `N/A`, HELD_OUT_TEST as sealed, and fixture limitations alongside comparison tables.
- **Mobile research dashboard:** stacks cards vertically; comparison/result tables are contained in their own horizontal scroll areas. The document itself did not trigger the tested horizontal-overflow condition.
- **Infeasible trip:** shows the failed run and its daily-driving reason, retains revision history, and does not render a fabricated itinerary.
- **Other flows:** demo cards/templates, evaluation rows, memory UI, tool activity, settings, and trip revisions have captured screenshots in the same evidence folder.

## Acceptance and limits

The pinned CI run passed the Chromium product journey and uploaded screenshots after the workflow completed. The broader stage browser record includes desktop, laptop, and 390 px mobile checks; mobile overflow fixes were made during memory/context and learning acceptance. No browser console or page error was reported by the v0.9 stage run. Current visual evidence proves only these automated local flows and viewports. It does not replace a human design review or validate live provider/LLM interactions.

## Registry-pulled v1.0.0 stack

A second Playwright Chromium run exercised the published digest-pinned images at `http://127.0.0.1:4185` and captured 21 images under `screenshots/registry-pull-v1.0.0/`. Automated layout assertions passed at 1440×900, 1280×800, and 390×844. The run reported zero console/page errors. I reviewed the registry-backed overview and mobile research dashboard: the product mode and fixture data are disclosed, the research page shows `NOT_RUN` where a comparable set is unavailable, and held-out data remains marked sealed. All records shown are synthetic test data.