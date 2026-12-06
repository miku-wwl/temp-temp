# VoyageMind v1.0.0 — Autonomous Travel Planning & Agent Research Platform

## 发布定位

VoyageMind v1.0.0 是可本地运行的旅行约束规划产品与 Agent 研究平台基线。产品、离线研究基础、CI、Docker Hub 镜像拉取及本机 Compose 浏览器验收通过；最终状态为 **PARTIAL_GO**，因为付费 Live Model、封存测试集评估和真实模型权重训练没有执行。

## 本版内容

- React/TypeScript 前端，FastAPI/LangGraph 后端，PostgreSQL 持久化，OR-Tools 约束优化与独立结果校验。
- 默认 `FIXTURE_MODEL`、模拟旅行数据和零付费模型调用；研究请求及预算边界会在界面和结果中明确显示。
- 支持单 Agent fixture 路径、顺序专家、Supervisor/Workers、Parallel Workers，以及 memory/context、reward、evaluation 和 CPU tabular policy 的离线研究入口。
- 本地 stdio MCP 工具服务、受限 loopback browser workflow、只读 geocoding/routing/weather provider adapters。
- 可复现的版本化数据集、逐场景结果、来源与 SHA 清单。所有研究结论均保留其合成数据边界。

## 验收摘要

- 最终主分支：`2ab3ed80cb870af002c64f970395d3222b1ea782`；精确 main CI 全部通过：[run 47676327509](https://github.com/miku-wwl/voyage-mind/actions/runs/47676327509)。
- 应用与 Docker Hub 镜像构建源：`43c71711281d2bfcd38fb93eb9ca77c3cbf37938`。带有 OCI source、revision、version 元数据。
- Registry Pull Compose 在本机通过；PostgreSQL、backend 和 frontend 均为 healthy。实际 Playwright Chromium 产品旅程通过，21 张桌面、笔记本、手机截图随验收包保存。行程在后端及 PostgreSQL 分别重启后仍可读。
- Docker Hub 镜像：
  - `docker.io/minglai/voyagemind-backend:1.0.0` — `sha256:f1345db943cdd1ae5dcdbfbc3587bb574c70ff3555fde9a950fec44529c50901`
  - `docker.io/minglai/voyagemind-frontend:1.0.0` — `sha256:c295c57cbffa3cc88531f9eade9ce459e2d38381a64d3e9e3c427ab1fc7ec54a`
- `compose.release.yml` 以 digest 固定镜像，并将应用研究记录默认绑定到镜像的源码 SHA。请从本 Release 下载该文件。

## 离线研究结果

- `planning-research-v2` 有 136 个合成场景，每个 TRAIN/DEVELOPMENT/VALIDATION/HELD_OUT_TEST split 各 34 个。5 个策略仅在 TRAIN 和 VALIDATION 各运行一次；每次 26 个可评分、8 个 `NOT_TESTED`。全部 340 行原始数据保留。五个策略在 VALIDATION 都为 24/26 成功（92.31%）、零测得硬约束违规；相对 deterministic baseline 的任务成功率比较为 26 个平局。奖励均值并不相同，且没有统计显著性分析。HELD_OUT_TEST 仍封存。
- Memory/context fixture 包括 8 个合成场景、4 种 memory × 4 种 context，共 128 行；样本太小，不支持泛化结论。`SEMANTIC_MEMORY` 使用关键词重叠，不是 embedding/vector search。
- v0.4 的 72 例多 Agent fixture 结果全部成功，但没有任务成功优势；v1.0 对比同样没有显示多 Agent 任务成功提升，并使用更多工具调用。
- 130 个合成 TRAIN experience 通过了程序化来源及奖励范围审计；审批不是人工审阅。冻结的 tabular category router 对每类都选 deterministic baseline，没有提升。Replay 使用已存结果，不产生新 Agent trajectory。

## 未执行及限制

- Live LLM、Live DSPy/GEPA 优化及其 token/latency/cost 实验：`NOT_TESTED` / `NOT_EXECUTED`。本工作没有模型 API 调用，记录的模型调用费用为 USD 0；GitHub Actions 账户账单状态未核实。
- CPU 学习路由不是在线 RL，也未修改模型参数。未运行 Agent Lightning/VERL 原生训练、CUDA/GPU 或云训练；模型权重训练为 `NOT_EXECUTED`。
- Nominatim、OSRM demo、Open-Meteo 各有一个先前只读单例观察，不代表可靠性，也未合并为默认真实行程数据。没有真实机票、住宿库存、租车、预订或支付接入。
- 公开免费服务的条款/配额可能变化。未来模型实验预算表是审批建议，不是已授权费用。

更完整的实验方法、限制、部署验收与截图在配套研究报告中。请勿把 fixture 结果解释为 Live Agent 或真实旅行服务质量证明。