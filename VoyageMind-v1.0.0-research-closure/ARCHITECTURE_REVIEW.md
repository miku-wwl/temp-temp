# VoyageMind v1.0 Architecture Review

## Product shape

VoyageMind is a local-first travel-planning product and offline research workbench built as a modular monolith. The browser client is a React/TypeScript/Vite application served by a small static frontend container. A FastAPI backend owns domain logic, agent execution, planning, tools, research APIs, and persistence. PostgreSQL is the durable store, with Alembic migrations.

## Request and planning path

1. The frontend submits a structured trip request and shows persisted run/events over the API/SSE path.
2. A bounded LangGraph runtime records state transitions and chooses registered fixture/tool actions under step and tool-call limits.
3. Deterministic data adapters provide synthetic travel options by default. Explicit read-only providers remain separate observations.
4. OR-Tools CP-SAT solves the modeled date, budget, must-visit, exclusion, and driving constraints.
5. An independent validator checks the candidate and records limitations such as simulated prices and unverified real-world constraints.
6. Trips, revisions, agent events, tool calls, evaluation runs, experiences, frozen policies, and user-confirmed memories are persisted in PostgreSQL.

## Agent and research modules

- **Strategies:** deterministic solver, bounded LangGraph fixture tool loop, and fixture-backed multi-agent sequential, supervisor, and parallel patterns. Live LLM performance is `NOT_TESTED`.
- **Tool registry:** typed local tools, separate provider adapters, an allowlisted loopback browser workflow, and a local stdio MCP server.
- **Memory/context:** PostgreSQL episodic, semantic-labelled, and procedural records, transient Working Memory, precedence/confirmation rules, retrieval and compression strategies. Semantic-labelled retrieval is lexical, not embedding-backed.
- **Evaluation:** hash- and source-scoped dataset manifests, TRAIN/DEVELOPMENT/VALIDATION/HELD_OUT_TEST split boundaries, scenario-level exports, paired comparisons, observable trajectories, failure categories, and reward components.
- **Learning:** review-gated synthetic experience import, frozen tabular empirical-reward category routing, and an Agent Lightning handoff envelope that marks fixture rows ineligible for native training.

## Runtime controls

The default is `FIXTURE_MODEL`, simulated data, zero-dollar model budgets, bounded steps/tools/output, and no outbound model request. A live adapter requires explicit provider configuration, pricing, nonzero caps, and an API key. Public data tools require deliberate mode flags and remain isolated from default itinerary estimates. No booking or payment path exists.

## Deployment and security boundaries

The default deployment is Docker Compose with PostgreSQL, a backend, and a frontend. Release images are distroless runtime images pinned by digest in the release Compose file after publication. The product does not add Kubernetes, microservices, a hosted multi-tenant service, or a separate cloud stack. Third-party frontend notices are generated into the served build; Python runtime license texts are shipped with the installed distributions.

## Architecture verdict

The implementation is coherent for local demonstrations and controlled offline research. The OR-Tools solver and independent validator carry the hard-constraint role; the fixture agent should not be treated as an LLM. Persistent research artifacts make outcomes inspectable, while held-out sealing and `NOT_TESTED` states prevent unexecuted dimensions from being silently reported as success. Live-model, vector-retrieval, provider-reliability, and model-training components remain research work, not validated architecture claims.
