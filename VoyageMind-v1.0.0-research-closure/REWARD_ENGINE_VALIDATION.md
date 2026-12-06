# Reward Engine Validation

## Contract

`voyagemind-reward-v1` combines observed, normalized components for task completion, hard-constraint satisfaction, budget and time feasibility, route feasibility, preference satisfaction, tool efficiency, cost efficiency, and replanning quality. Component weights are persisted with the reward record. The score is bounded to `[-1, 1]`.

Hard constraints are a non-compensable gate: any measured hard-constraint violation forces reward to `-1.0`, regardless of efficiency. A missing plan is handled against the scenario's expected outcome: failure to produce a required feasible plan is capped at `-0.25`, while correct detection of infeasibility or insufficient data is not treated as an ordinary plan failure. Components without evidence are omitted rather than assumed to pass. `NOT_TESTED` rows are not scored.

## Validation evidence

The reward calculation, hard gate, bounded input checks, missing candidate cases, and `NOT_TESTED` handling are covered by unit tests and PostgreSQL integration checks in the repository. On the v1.0 `planning-research-v2` runs, all 260 scored run rows (10 × 26) had zero measured hard-constraint violations. This only establishes the invariant on the recorded fixture outputs; it is not proof against every runtime input or real-world constraint.

The deterministic baseline mean reward was 0.9548 on VALIDATION; LangGraph, parallel, and sequential fixture strategies each averaged 0.8896; supervisor/workers averaged 0.8813. They had equal 92.31% task success, but reward was not tied. The frozen learned policy selected the deterministic baseline and replayed mean reward 0.9548, with no measured gain over that baseline.

## Scope limits

The current synthetic data do not measure provider bills, true travel cost accuracy, live route safety, traveler satisfaction, or unintended real-world side effects. Cost- and side-effect-related reward components are not inferred from a zero-call run. The reward is a research signal; it is not a calibrated estimate of itinerary quality or user utility.
