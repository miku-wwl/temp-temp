# Memory and Context Research

## Implemented memory model

VoyageMind stores `EPISODIC`, `SEMANTIC`, and `PROCEDURAL` records with provenance, confidence, tags, expiry, enablement, and user confirmation. Task-scoped Working Memory is transient. Current task instructions take priority; conflicting or inferred stored preferences require confirmation, and disabled or expired records are excluded.

Context strategies include `FULL_HISTORY`, `SLIDING_WINDOW`, `RELEVANT_MEMORY_RETRIEVAL`, and `STRUCTURED_COMPRESSION`. The reduction path protects trip goals, constraints, budgets, permissions, source metadata, plan, and task state. The PostgreSQL migration is additive. The implementation does not deploy pgvector or an embedding model; `SEMANTIC_MEMORY` currently means deterministic keyword overlap.

## Fixture evaluation

`memory-context-v1` contains eight project-authored synthetic scenarios and synthetic memory records. The evaluator crossed four memory strategies with four context strategies for 128 rows (eight scenarios × 16 combinations). It made zero model calls. Token counts are serialized-character estimates divided by four, not tokenizer counts or provider usage.

Selected descriptive results from the v0.3 fixture run:

| Memory and context | Task success | Preference recall | Retrieval accuracy | Context reduction | Constraint preservation |
| --- | ---: | ---: | ---: | ---: | ---: |
| SEMANTIC_MEMORY + FULL_HISTORY | 100% | 100% | 100% | 0% | 100% |
| SEMANTIC_MEMORY + RELEVANT_MEMORY_RETRIEVAL | 100% | 100% | 100% | 63.92% | 100% |
| HYBRID_MEMORY + RELEVANT_MEMORY_RETRIEVAL | 87.5% | 100% | 93.75% | 63.37% | 100% |
| STRUCTURED_MEMORY + RELEVANT_MEMORY_RETRIEVAL | 62.5% | 75% | 93.75% | 64.84% | 100% |
| NO_MEMORY + RELEVANT_MEMORY_RETRIEVAL | 25% | 25% | 100% | 68.74% | 100% |

These are eight-case authored-fixture results, not evidence of general semantic retrieval quality. Keyword overlap, small sample size, feature-authored scenarios, and lack of an independent or live-model evaluation limit the conclusion. Hybrid retrieval also performed worse than the semantic-labelled fixture on some cases.

## Product and research boundary

Memory CRUD, context preview, memory/context evaluation, PostgreSQL persistence, and UI flows are implemented and covered by offline tests and browser acceptance. Current-task override and mobile layout are included in the acceptance record. The planning research evaluator records memory/context as `NOT_APPLIED` for the v1/v2 planning runs; the separate memory/context fixture is not a persisted planning evaluation.

No user travel memory was used in the final synthetic research exports. No embedding call, vector database, live model, or paid storage service was used. Any future embedding experiment needs a separate authorization and a frozen independent evaluation protocol.
