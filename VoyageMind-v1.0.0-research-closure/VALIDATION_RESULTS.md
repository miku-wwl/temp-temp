# Validation Results

**Release candidate:** VoyageMind 1.0.0  
**Report date:** 2026-12-06 (client date, Pacific/Auckland)  
**Disposition:** `PARTIAL_GO` under the Master Execution Plan's final verdict policy.

## Engineering acceptance

| Check | Result | Evidence |
| --- | --- | --- |
| Backend lint, type checks and tests | PASS | Final main CI `47676327509` on `2ab3ed80cb870af002c64f970395d3222b1ea782`, passed in 4m21s. |
| Frontend tests and production build | PASS | Same main CI run. |
| PostgreSQL migrations/integration | PASS | Same main CI run. |
| Real Chromium product journey in CI | PASS | Same main CI run. |
| API restart and database persistence in CI | PASS | Same main CI run. |
| Container build, platform and OCI labels | PASS | Same main CI run. |
| Container vulnerability scan | PASS at configured High/Critical threshold | This does not mean zero lower-severity findings. |
| Secret scan and dependency audits | PASS | Same main CI run and merged PR checks. |
| Local registry pull and Compose runtime | PASS | `REGISTRY_PULL_DEPLOYMENT.md`. |
| Local Chromium journey against pulled images | PASS | 21 screenshots and `browser-e2e-result.json`. |
| Browser JavaScript console errors | 0 | Local full browser journey. |
| GitHub Actions billing | BILLING_NOT_VERIFIED | Workflow ran on hosted runners; this report makes no account-billing claim. |

The workflow emitted Node.js 20 deprecation warnings for pinned actions being run under Node.js 24. The Vite production build also retains a large MapLibre chunk-size warning. Neither warning failed CI.

## Product and research acceptance

| Area | Result | Interpretation |
| --- | --- | --- |
| Local product workflow, fixture agent, OR-Tools constraints, replanning, memory and evaluation UI | PASS | Validated in CI and by local browser journey using synthetic requests. |
| Versioned research datasets and reproducible offline runner | PASS | Source and dataset hashes are recorded. |
| Planning strategy comparison | PARTIAL_GO | Five strategies, one run each on TRAIN and VALIDATION; 26 of 34 cases scored per split. HELD_OUT_TEST remains sealed. |
| Memory/context comparison | PARTIAL_GO | Eight synthetic scenarios; lexical keyword overlap is labeled semantic retrieval; no embedding/vector database. |
| Multi-agent comparison | PARTIAL_GO | Synthetic fixtures; more agent/tool calls did not improve task success. |
| CPU policy learning | PARTIAL_GO | Frozen tabular category router did not outperform the deterministic baseline. Replays reused stored outcomes. |
| DSPy/GEPA integration | PASS as an offline integration | Live prompt optimization was not run. |
| Agent Lightning handoff | PARTIAL_GO | Privacy-limited export exists; fixture rows are not native training data and are ineligible for training. No native Agent Lightning/VERL run. |
| Live LLM strategy validation | NOT_TESTED | No paid model calls were authorized or made. |
| Real route/weather/places providers | PARTIAL_GO | One read-only observation per provider was made earlier; not end-to-end integrated into default itinerary estimates. |
| Flights, lodging inventory, rental cars, booking/payment | NOT_TESTED | Not connected; VoyageMind is not a booking service. |
| Real model-weight training | NOT_EXECUTED | No CUDA/GPU or cloud training was run. |

## Final verdicts

```text
PRODUCT_V1_0 = GO (local fixture-mode research product)
ENGINEERING_ACCEPTANCE = GO
AGENT_RESEARCH_INFRASTRUCTURE = GO
LIVE_AGENT_RESEARCH = NOT_TESTED
AGENT_LEARNING_RESEARCH = PARTIAL_GO
REAL_MODEL_WEIGHT_TRAINING = NOT_EXECUTED
FINAL_VOYAGEMIND_V1_0 = PARTIAL_GO
```

The v1.0.0 release is positioned as a research-ready platform. The `PARTIAL_GO` status preserves the boundary between a working product and offline research infrastructure versus unexecuted paid/live-model, held-out, and model-weight training experiments.

## Release

- GitHub Release `v1.0.0`: https://github.com/miku-wwl/voyage-mind/releases/tag/v1.0.0
- Annotated tag target: `43c71711281d2bfcd38fb93eb9ca77c3cbf37938`.

## CI links

- M3 main CI (`e184ee07b35c44ebc8048cd3d75f66064720ef8d`): https://github.com/miku-wwl/voyage-mind/actions/runs/47674850806
- Source-provenance Compose PR #8 CI (`45aa05c4f1f02e23ba689e48e2a8bf976a796290`): https://github.com/miku-wwl/voyage-mind/actions/runs/47675829789
- Final main CI (`2ab3ed80cb870af002c64f970395d3222b1ea782`): https://github.com/miku-wwl/voyage-mind/actions/runs/47676327509