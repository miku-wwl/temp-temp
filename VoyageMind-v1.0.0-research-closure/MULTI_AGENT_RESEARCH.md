# Multi-Agent Research

## Implementation

VoyageMind provides sequential specialists, supervisor/workers, and parallel research workers in the existing LangGraph modular monolith. Workers share one scenario-scoped budget ledger, including limits for tool and agent-node calls. An OR-Tools solver and independent validator remain responsible for hard constraints and final plan checks. The worker timeout is cooperative: blocking adapters still require their own I/O timeouts.

## v0.4 controlled fixture study

The v0.4 acceptance run compared four fixture strategies on 72 authored synthetic scenarios. Every strategy completed 72/72 with no measured hard-constraint violations. Tool calls were 243 for the single-agent fixture and 231 for each multi-agent pattern; all strategies had nine duplicate tool calls. Multi-agent patterns increased agent-node calls relative to the single-agent flow. The parallel efficiency metric was 58.87% for the fixture workers and describes local deterministic scheduling only.

| Strategy | Success | Tool calls | Agent/decision node calls | Mean local latency |
| --- | ---: | ---: | ---: | ---: |
| LangGraph single-agent fixture | 72/72 | 243 | 321 fixture decision steps | 59.75 ms |
| Sequential specialists | 72/72 | 231 | 441 | 25.38 ms |
| Supervisor and workers | 72/72 | 231 | 816 | 29.87 ms |
| Parallel research workers | 72/72 | 231 | 519 | 28.92 ms |

The benchmark showed no task-success advantage; local timing is not provider latency or a live parallelism claim.

## v1.0 comparable VALIDATION runs

On `planning-research-v2` at source `ff08b5e767871cded65a774e40c5b834b5d1326f`, all fixture strategies had 24/26 task success (92.31%) on VALIDATION and zero measured hard-constraint violations. Each multi-agent alternative tied the deterministic baseline on task success across all 26 scored pairs. Mean reward was 0.8896 for parallel and sequential workers, 0.8813 for supervisor/workers, and 0.9548 for the deterministic baseline. Mean tool calls were 3.269 for each multi-agent pattern and 0 for the baseline. Statistical significance was not computed.

No live model was called, so agent-node call counts must not be described as LLM calls. Estimated context-token fields are character-based fixture estimates. The 8 `NOT_TESTED` cases per run are excluded from scores.

## Conclusion and limits

Shared budgets, trace summaries, tool accounting, and the comparison path are implemented. The existing synthetic evidence shows equivalent scored task-success rates and higher fixture tool use for multi-agent patterns; it does not show a quality improvement or justify live-agent claims. Real model latency, token use, billed cost, worker failure under provider variability, adversarial content handling by an LLM, and real travel performance were not measured. HELD_OUT_TEST remains sealed.
