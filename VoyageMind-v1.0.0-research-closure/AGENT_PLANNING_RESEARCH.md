# Agent Planning Research

## Research question

Can fixture-backed agent strategies improve constraint-aware travel planning over a deterministic OR-Tools baseline on frozen synthetic scenarios? This work evaluates software behavior on authored fixtures. It does not evaluate live LLM planning quality, real travel data, or generalization to travelers.

## Dataset and methods

The v0.2 planning suite, `planning-research-v1`, contains 72 authored scenarios split into 24 DEVELOPMENT, 24 VALIDATION, and 24 HELD_OUT_TEST cases. Its baseline and LangGraph fixture results were both 100% task success with no measured hard-constraint violations. Route, schedule, availability, and price observations were synthetic. The live-model and three planned strategies were not tested at that stage.

`planning-research-v2` expands to 136 scenarios, with 34 in TRAIN, DEVELOPMENT, VALIDATION, and HELD_OUT_TEST. Five strategies were run once each on TRAIN and VALIDATION at application source `ff08b5e767871cded65a774e40c5b834b5d1326f`. Each run has 34 rows; 26 are scorable offline and 8 are `NOT_TESTED`. The HELD_OUT_TEST split remains sealed. The raw exports, manifests, and scenario rows are retained under `evidence/planning-research-v2-ff08b5e/runs/`.

The planning strategies are `DETERMINISTIC_OR_TOOLS_BASELINE`, `LANGGRAPH_FIXTURE_AGENT`, `MULTI_AGENT_PARALLEL_RESEARCH`, `MULTI_AGENT_SEQUENTIAL_SPECIALISTS`, and `MULTI_AGENT_SUPERVISOR_WORKERS`. The LangGraph paths use deterministic fixture decisions and simulated tools; OR-Tools solves the constrained plan and an independent validator checks the candidate. No LLM API call occurred.

## v1.0 research comparison

All five strategies achieved 24/26 scored cases (92.31%) on both TRAIN and VALIDATION, with zero measured hard-constraint violations. In the paired VALIDATION task-success comparison, each alternative tied the deterministic baseline on all 26 scored scenarios: 0 improvements, 0 regressions, 26 ties. Statistical significance was not computed.

| VALIDATION strategy | Task success | Mean reward | Mean tool calls |
| --- | ---: | ---: | ---: |
| Deterministic OR-Tools baseline | 92.31% | 0.9548 | 0.000 |
| LangGraph fixture agent | 92.31% | 0.8896 | 3.115 |
| Parallel research workers | 92.31% | 0.8896 | 3.269 |
| Sequential specialists | 92.31% | 0.8896 | 3.269 |
| Supervisor and workers | 92.31% | 0.8813 | 3.269 |

Task-success ties do not mean every metric tied: the deterministic baseline had the highest mean reward in this run group and used no tools. Reward is based on the versioned observed-component formula and synthetic fixture evidence. It is not a travel-quality or billing measure.

## Implemented and untested strategy boundaries

The release implements a deterministic baseline, bounded LangGraph fixture tool/action-observation flow, and hybrid OR-Tools planning with independent validation. Multi-agent patterns support shared per-scenario tool and agent-call ledgers. Direct LLM planning, live ReAct behavior, Plan-and-Execute, and Reflection are not validated as live-model strategies. `LIVE_MODEL_VALIDATION=NOT_TESTED`; no claim of autonomous live travel planning follows from these fixtures.

The eight excluded rows cover dimensions such as memory precedence, context relevance budgets, adversarial tool content, and stale/incomplete live data. Their exclusion is intentional and visible; it is not a success.

## Reproducibility

- `EXPERIMENT_RESULTS.json` records the ten run summaries and paired task-success comparison.
- `EXPERIMENT_RESULTS.csv` contains 340 scenario-level rows.
- `EVALUATION_DATASET_MANIFEST.json` records dataset hashes, split sizes, and evidence scope.
- `evidence/planning-research-v2-ff08b5e/` retains ten API exports, the comparison response, and learning exports.
- Source commit, dataset hash, split, strategy, and run ID are recorded for each run.

The evidence is a small descriptive fixture study. It does not establish statistical significance, live-agent quality, production reliability, or real-world generalization.
