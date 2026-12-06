# Frontend Visual QA — v0.6.0

Tested using real headless Chromium against the isolated local Compose stack at `127.0.0.1:4177`.

- Desktop: 1440×900, light mode and dark mode. Evaluation configuration, saved runs, paired comparison, run metrics, failure analysis, and trajectory detail were visible.
- Mobile: 390×844, light mode. The page remained within a 390 px document width; no horizontal overflow was detected.
- The HELD_OUT_TEST option was visibly disabled; ALL was labeled as non-held-out splits.
- Browser page errors: 0.

Screenshots:

- [Desktop light — configuration](evaluation-desktop-light.png)
- [Desktop light — paired results](evaluation-desktop-light-results.png)
- [Desktop dark](evaluation-desktop-dark.png)
- [Mobile light](evaluation-mobile-light.png)

The run data and exports are synthetic/fixture-only. Visual QA does not validate live model output, external travel data, or a production-hosted site.
