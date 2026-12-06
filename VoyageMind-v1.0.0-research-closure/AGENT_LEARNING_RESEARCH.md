# Agent Learning Research

## Learning path delivered

The v0.7 implementation defines versioned rewards, a review-gated experience store, a CPU policy trainer, paired validation replay, and a privacy-limited Agent Lightning handoff format. Imported experiences carry dataset/source/split provenance, category, strategy, outcome, reward, failure category, and summarized tool names; raw requests, user trip data, tool arguments, and hidden reasoning are excluded.

The reward version `voyagemind-reward-v1` maps observed normalized components to `[-1, 1]`. A hard-constraint violation is a non-compensable `-1.0` gate. Missing candidates are penalized when the scenario requires a feasible plan; correct infeasible/insufficient-data detection is handled separately. Unobserved components are omitted, and `NOT_TESTED` scenarios receive no reward. Fixture runs do not provide real token cost or side-effect measurements.

## Offline policy and experience results

Five TRAIN and five VALIDATION runs used `planning-research-v2` with the same dataset hash and source commit. A script checked 130 synthetic TRAIN experiences for provenance and reward bounds; malformed records were 0 and all 130 were programmatically approved. This approval was an automated audit, not a human review. A frozen `TABULAR_CONTEXTUAL_EMPIRICAL_REWARD_ROUTER` was fit from TRAIN rewards only. It deterministically selects the highest observed mean-reward strategy by category; in this small data set it selected the deterministic baseline for every category.

| VALIDATION router | Success | Mean reward | Hard violations | Mean tool calls |
| --- | ---: | ---: | ---: | ---: |
| Fixed deterministic baseline | 92.31% | 0.9548 | 0 | 0.000 |
| Rule-based router | 92.31% | 0.9438 | 0 | 0.769 |
| Learned category router | 92.31% | 0.9548 | 0 | 0.000 |

No-experience, retrieval-only, and experience-guided replay each returned 92.31% success, 0.9548 mean reward, and zero hard violations. These are paired replays over stored VALIDATION outcomes, not new trajectories. The learned policy did not improve on the fixed baseline. HELD_OUT_TEST remains sealed; an attempt to evaluate it was rejected with HTTP 409.

## Agent Lightning and weight training

The export contains a VoyageMind JSONL handoff envelope for 26 scorable TRAIN fixture rows. Every row is marked `training_eligible: false` because fixture runs lack model request text, token IDs, and log probabilities. This is not a native Agent Lightning or VERL dataset. No Agent Lightning service, VERL trainer, CUDA stack, or cloud/GPU runtime was executed.

The integration note records upstream Agent Lightning `v1.0.3` (MIT, Python `>=3.12`) as the research snapshot. VoyageMind deliberately does not add it as a runtime dependency. Native rollout training requires a compatible CUDA/VERL/vLLM stack; the workstation has no NVIDIA GPU. The adapter stays an allowlisted data boundary and refuses to synthesize missing token-level training data.

`REAL_MODEL_WEIGHT_TRAINING=NOT_EXECUTED`. The CPU tabular router is not model-weight training, online reinforcement learning with exploration, or an LLM update. No model parameters changed and no paid model calls were made.
