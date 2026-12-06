# DSPy Prompt Optimization Research

## Delivered

The repository contains an optional DSPy/GEPA research path, not a production runtime dependency. It can prepare a zero-call run, build examples from TRAIN and DEVELOPMENT, require a committed source and frozen candidate provenance, refuse HELD_OUT_TEST, disable response caching/retries, maintain separate optimization and frozen-validation ledgers, reserve a request before each call, and record a run manifest before the first provider request.

The validation design is: use TRAIN to propose prompt variants, DEVELOPMENT to select, freeze the candidate, then compare baseline and candidate on VALIDATION. HELD_OUT_TEST is not loaded by the runner. The adapter is an implementation boundary; it does not mean prompt optimization completed.

## Execution status

`LIVE_DSPY_OPTIMIZATION=NOT_EXECUTED`; VoyageMind model calls and billed model cost for this work were 0 and $0. The live runner requires an explicit authorization flag, a dedicated API key, exact official endpoint, current price card, clean source tree, nonzero request/cost caps, and a separately authorized spend. No API key, consumer subscription, or account access is treated as permission to spend.

The project budget proposal illustrates an 80-request smoke tier with a suggested $10 approval ceiling, a 300-request comparison with $37, and 1,000 requests with $122. These are estimates and approval discussion amounts, not authorization or guarantees. Recheck provider pricing and account usage controls before a future run. Full methodology and calculations are in `LIVE_MODEL_EXPERIMENT_BUDGET.md`.

## Limits

No optimized prompt candidate, frozen live evaluation, provider latency, token usage, or model bill was produced. The fixture evaluations are not DSPy model requests and cannot stand in for a GEPA experiment. Any future experiment must retain the train/development/validation separation and the sealed test set.
