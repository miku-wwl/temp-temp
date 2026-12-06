# Research Limitations

## Live model and learning

- Live LLM planning and live strategy validation were not executed. The default and evaluated paths use deterministic fixtures or the OR-Tools baseline.
- Direct LLM planning, Plan-and-Execute, and Reflection remain unimplemented as validated live methods.
- DSPy/GEPA live prompt optimization was not run; there is no measured optimized prompt or provider cost.
- CPU policy learning is a small frozen category-conditioned empirical-reward router. It did not improve on the baseline and does not use online exploration.
- Real model-weight training was not executed. Agent Lightning/VERL native training was not installed or run.
- The 130 experience approvals were produced by a script audit, not a manual review.

## Data and evaluation

- Evaluation datasets are project-authored synthetic tasks. City references use existing Wikidata CC0-backed fixture coordinates; route, schedule, activity, accommodation, flight, price, and provider observations are synthetic or deterministic.
- `planning-research-v2` has 34 cases in each split; 8 per run are `NOT_TESTED`, and the v1.0 run group scored only 26 per split.
- `HELD_OUT_TEST` remains sealed. No independent human-authored challenge set or statistical-significance analysis was completed.
- Five strategies were run once per TRAIN/VALIDATION split. Paired VALIDATION task-success comparisons tied, but reward means varied; small sample size and single runs limit inference.
- The memory/context set has eight synthetic cases. “Semantic” retrieval is lexical keyword overlap, not vector search or embedding-based semantic retrieval.
- Character-derived context-token counts are estimates, not model tokenizer usage.

## Real-world tools and product scope

- v0.5 made one explicit read-only request to each of Nominatim, OSRM demo, and Open-Meteo. These one-case observations do not estimate reliability, coverage, provider freshness, or forecast/route quality.
- Read-only provider results are not merged into the default deterministic itinerary estimates.
- Live flight inventory, accommodation inventory, rental cars, bookings, and payment are not connected. The product is not a booking service.
- The browser is loopback-only and allowlisted; local fixture isolation is not evidence of LLM prompt-injection resistance.

## Security, resource, and operational boundaries

- Third-party free-service terms and published quotas can change; recheck before increasing request volume or using commercially.
- The live model budget is a proposal only; no paid model API call or cloud/GPU resource was authorized or used.
- The local main CI emitted GitHub Actions Node.js 20 deprecation warnings for pinned actions running under Node.js 24. Workflows passed, but action runtime migration remains maintenance work.
- Vite retains a large MapLibre chunk-size build warning (about 1.1 MB in local acceptance records); production build succeeds.
- Public Docker Hub tags identify the release images; the Compose manifest is pinned by immutable digest after registry verification.

These boundaries are part of the release disposition: `FINAL_VOYAGEMIND_V1_0=PARTIAL_GO`.
