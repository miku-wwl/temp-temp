# VoyageMind v1.0.0 研究就绪产品与 Agent 研究平台验收报告

**报告日期：** 2026-12-06（Pacific/Auckland 客户端日期）  
**产品版本：** 1.0.0  
**最终判定：** `PARTIAL_GO`  
**GitHub Release：** https://github.com/miku-wwl/voyage-mind/releases/tag/v1.0.0

## 1. 验收结论

VoyageMind 已形成可以本机运行、通过 Docker Hub digest 拉取、以 PostgreSQL 保存状态，并可复现离线 Agent 研究的 v1.0.0 基线。产品和工程验收通过；离线研究代码和数据链可用，但结果只支持有限的合成场景结论。Live Model、封存测试集、真实旅行库存及模型权重训练均未验证或执行，因此按 Master Execution Plan 保留总体 `PARTIAL_GO`。

```text
PRODUCT_V1_0 = GO（本地 Fixture 模式产品）
ENGINEERING_ACCEPTANCE = GO
AGENT_RESEARCH_INFRASTRUCTURE = GO
LIVE_AGENT_RESEARCH = NOT_TESTED
AGENT_LEARNING_RESEARCH = PARTIAL_GO
REAL_MODEL_WEIGHT_TRAINING = NOT_EXECUTED
FINAL_VOYAGEMIND_V1_0 = PARTIAL_GO
```

## 2. 版本、主分支和 Release

- 正式 tag `v1.0.0` 是 annotated tag，指向应用源码 `43c71711281d2bfcd38fb93eb9ca77c3cbf37938`。这是两张正式 Docker 镜像的 OCI revision。
- 最终 `main` 为 `2ab3ed80cb870af002c64f970395d3222b1ea782`。PR #8 在发布 Compose 默认配置中传入镜像 revision，使应用的评估/学习清单可以记录正确源 SHA；该配置不改变已发布镜像内容。
- 最终精确 main CI：run `47676327509`，4 分 21 秒，成功。该流水线通过 Python lint/type/tests、依赖审计、前端测试/构建、PostgreSQL migration/integration、真实 Chromium 产品旅程、重启持久化、容器构建、OCI 标签、运行健康、容器扫描和 Secret Scan。
- Release 标题：**VoyageMind v1.0.0 — Autonomous Travel Planning & Agent Research Platform**。保留了 v0.1.0 和 v0.1.1 原有 Releases；v0.2 到 v0.9 的研究点作为阶段 tag 保留。
- Release 附带 digest 固定的 `compose.release.yml` 和 `CONTAINER_PUBLICATION.json`。版本历史见 `VERSION_HISTORY.md`。

## 3. 产品和架构

VoyageMind 是本机研究平台，不是旅游预订网站。前端使用 React、TypeScript、Vite、TanStack Router/Query 和 MapLibre；后端使用 Python、FastAPI、LangGraph、Pydantic、SQLAlchemy、Alembic、PostgreSQL 与 OR-Tools。应用保留模块化单体结构，以 PostgreSQL 持久化行程、修订、偏好、记忆、Agent 运行和评估记录。

规划路径把 LangGraph Agent/工具流程与 OR-Tools 约束求解结合，再由独立 validator 检查预算、日期、出行和行程约束。默认运行 `FIXTURE_MODEL` 和 `SIMULATED_DATA`，默认模型支出上限为 USD 0。环境变量与 OpenAI-compatible provider 入口受到单次/批次预算、步骤、工具调用和时限限制；但真实 provider 调用没有进行验证。

界面包括行程创建、Agent Activity/SSE、行程和修订、地图、预算/约束检查、保存地点、Memory、Evaluation、Research Dashboard、演示模板和策略结果。UI 会显示模型调用成本不可用或 `NOT_TESTED`，不会把缺失数据显示成零或成功。

## 4. Agent、工具和记忆能力

| 能力 | v1.0 状态 | 证据边界 |
| --- | --- | --- |
| LangGraph fixture tool/action-observation path | 已实现并通过本地/CI 旅程 | 使用确定性 fixture；不是 Live LLM Agent 验证。 |
| OR-Tools hybrid planning and independent validation | 已实现并通过约束测试 | 真实路线、时间表和价格仍是模拟或静态参考数据。 |
| Sequential specialists、Supervisor/Workers、Parallel Workers | 已实现并比较 | 研究为合成 fixture；未证明实时模型协作收益。 |
| Direct LLM、Live ReAct、Plan-and-Execute、Reflection | `NOT_TESTED` | 没有授权模型调用。 |
| Memory | EPISODIC、SEMANTIC、PROCEDURAL 持久化；任务级 working memory | 当前 semantic retrieval 是关键词重叠，没有 embeddings 或 pgvector。 |
| Context Engineering | FULL_HISTORY、SLIDING_WINDOW、RELEVANT_MEMORY_RETRIEVAL、STRUCTURED_COMPRESSION | token 数是字符近似值，不是供应商 tokenizer 用量。 |
| MCP | 本地 stdio MCP 服务及能力注册表已实现 | 不代表任意远程 MCP server 已做安全或兼容性验证。 |
| Browser | loopback HTTP allowlist 与浏览器流程已实现 | 不是无边界互联网浏览器；没有 LLM prompt-injection 抵抗证据。 |

## 5. 真实工具和旅行数据

v0.5 对公共只读服务各执行过一次请求：Nominatim 对 Auckland 地理编码 84.47 ms；OSRM demo 的 Auckland–Rotorua 路线为 226,712 m、10,370 秒、42 个简化点，839.76 ms；Open-Meteo 返回 Auckland 2026-12-07 至 2026-12-08 预报，492.38 ms。每个观测都只有一个样本，不估计可靠性或服务质量，且不会自动替换默认模拟行程数据。

Flight inventory、住宿库存、租车、预订和付款都没有接入。应用不提交真实旅行交易。v0.5 的 browser fixture API 和 browser path 均匹配 14/14 预期字段；browser path 对一次注入的 503 在两次提交后恢复、阻止一个外部 tracker、fixture 写入为零。这是测试隔离证据，不是 prompt-injection 防护证明。

## 6. 离线研究方法与结果

### Planning 和 Agent 策略

`planning-research-v1` 有 72 个项目编写的合成场景；当时 deterministic baseline 与 fixture agent 均为 100% 任务成功、无测得硬约束违规。`planning-research-v2` 有 136 个场景，TRAIN、DEVELOPMENT、VALIDATION、HELD_OUT_TEST 各 34 个。五种策略分别在 TRAIN 和 VALIDATION 各执行一次：总计 10 runs、340 个原始场景行；每次 26 个可评分，8 个 `NOT_TESTED`。HELD_OUT_TEST 保持封存。

五种策略在 TRAIN 和 VALIDATION 都是 24/26 成功（92.31%），零测得硬约束违规。VALIDATION 上每个替代策略与 deterministic baseline 的任务成功比较都是 26 个平局（0 提升、0 回退）。奖励均值不同：baseline 0.9548，LangGraph/parallel/sequential 为 0.8896，supervisor/workers 为 0.8813；多 Agent 平均工具调用为 3.115–3.269，baseline 为 0。未做统计显著性分析。该结果不支持“多 Agent 质量更好”的结论。

### Memory 和 Context

`memory-context-v1` 是 8 个合成场景；4 种 memory × 4 种 context 形成 128 行，未调用模型。部分语义关键词重叠组合在这 8 例上达到 100% 任务成功/偏好召回，但样本小且由项目编写，不能泛化为语义检索能力。没有 embedding 调用或向量数据库。

### Multi-Agent

v0.4 四种 fixture 策略在 72/72 合成场景完成，无测得硬约束违规；任务成功没有策略间优势。多 Agent 增加 Agent 节点工作量；本轮 v1.0 的 26 个 VALIDATION 比较仍为任务成功率平局，并产生更多工具调用。并行效率仅为本地确定性调度指标，不是云端或模型并行性能。

### Reward 和 Agent Learning

`voyagemind-reward-v1` 将实际观测的指标合并到 [-1, 1]；硬约束违规是不可补偿的 -1.0 gate，缺乏证据的组件不假设通过，`NOT_TESTED` 不计分。记录的 260 个可评分 run rows 均无测得硬约束违规，只能验证这些 fixture 输出。

130 条合成 TRAIN experience 经脚本检查来源与 reward 范围，无 malformed row，全部被程序化标记为 approved；这不是人工审核。冻结的 `TABULAR_CONTEXTUAL_EMPIRICAL_REWARD_ROUTER` 每个类别都选择 deterministic baseline。验证成功率、reward 和硬约束表现与固定 baseline 相同，没有测得收益。Experience retrieval 是对已保存结果的 replay，不是新的 Agent trajectory、在线探索或强化学习训练。

### DSPy 与 Agent Lightning

DSPy/GEPA 路径包含 TRAIN 生成、DEVELOPMENT 选择、冻结候选、VALIDATION 对照、独立请求/费用账本和 HELD_OUT_TEST 拒绝逻辑。Live optimizer 没有运行，没有候选 prompt、token 用量或模型账单。80 请求 / 建议 USD 10 的 minimal smoke 只是后续审批方案，不是本轮授权。

Agent Lightning/VERL 有受限的数据 handoff 适配和集成说明，但没有安装或运行原生训练。fixture 不含请求文本、token IDs 和 log probabilities，训练资格为 false。未训练或更改任何模型参数。

## 7. Docker Hub 与本机部署

Docker Hub `minglai` 下的两个 `1.0.0` 镜像均为 `linux/amd64` OCI 镜像，并含有 source、revision、version labels。标签发布前检查为不存在，远端 digest 与本地 build 结果一致；未覆盖现有版本，也没有推送 `latest`。

| 镜像 | Registry digest | OCI revision |
| --- | --- | --- |
| `docker.io/minglai/voyagemind-backend:1.0.0` | `sha256:f1345db943cdd1ae5dcdbfbc3587bb574c70ff3555fde9a950fec44529c50901` | `43c71711281d2bfcd38fb93eb9ca77c3cbf37938` |
| `docker.io/minglai/voyagemind-frontend:1.0.0` | `sha256:c295c57cbffa3cc88531f9eade9ce459e2d38381a64d3e9e3c427ab1fc7ec54a` | `43c71711281d2bfcd38fb93eb9ca77c3cbf37938` |

隔离 Compose 项目 `voyagemind-v100-release` 在 `http://127.0.0.1:4185` 拉取并启动了这两个 digest，连同 PostgreSQL 18.7。三个服务均 healthy，许可清单为 HTTP 200。合成 trip 在后端重启及 PostgreSQL 重启后仍能读取。Playwright Chromium 1.65.1 全产品旅程通过；桌面、笔记本、390 px 手机视口的自动布局断言通过，浏览器 console/page errors 为 0，保存了 21 张截图。专用 volume 仍保留，隔离栈仍运行。无全局 prune，也没有删除其他项目数据。

## 8. 测试、安全和成本

最终 main CI run `47676327509` 全绿，耗时 4m21s。Python Ruff/mypy/pytest、依赖审计、前端 lint/test/build、第三方许可生成、PostgreSQL migration/integration、真实 Chromium 旅程、API 重启持久化、镜像平台/OCI labels、runtime health、Trivy high/critical 阈值扫描和 secret scan 均通过。容器扫描通过配置阈值不等同于无低等级发现。固定 GitHub Actions 有 Node.js 20 弃用提示；生产前端仍有大型 MapLibre chunk 警告，均未阻断 CI。

本轮 Live LLM 调用数为 0，模型 API 调用成本为 USD 0。没有使用云资源、GPU、付费模型优化、预订或付款。GitHub Actions 账号级账单未核实，因此不推断全部 CI 使用零成本。

## 9. 限制与后续研究

1. 先设计独立的人工编写与盲测场景，再在授权范围内解封 HELD_OUT_TEST；增加重复试验并报告置信区间/显著性。
2. 若另行批准，先执行预算方案中的小规模 Live Model smoke（建议上限 80 请求、讨论用 USD 10 ceiling）；上线前重查价格并使用专用 API key 和账户级花费限制。当前未获授权，不自动调用。
3. 在不记录隐私或隐藏推理的前提下，将真实只读路线/天气/地点结果与行程约束的端到端准确率单独比较。
4. 对 lexical memory 与 embedding/vector retrieval 制定冻结检索基准；当前不部署 pgvector。
5. 只有获得独立 GPU/云与训练授权后，再评估 Agent Lightning/VERL 原生 trajectory 与模型权重训练；CPU router 不能替代此实验。
6. 将 pinned GitHub Actions 迁移到受支持的 Node.js runtime，并评估 MapLibre chunk 的加载策略。

## 10. 交付目录

- `VERSION_HISTORY.md` — 阶段 tag、merge 和 Release 关系。
- `LOCAL_RUNTIME_VALIDATION.md`、`REGISTRY_PULL_DEPLOYMENT.md` — 本机容器验收。
- `CONTAINER_PUBLICATION.json` — artifact、digest 与部署证据。
- `AGENT_PLANNING_RESEARCH.md`、`MEMORY_CONTEXT_RESEARCH.md`、`MULTI_AGENT_RESEARCH.md` — 研究方法与结果。
- `REAL_WORLD_TOOL_INTEGRATION.md`、`DSPY_OPTIMIZATION_RESEARCH.md`、`AGENT_LEARNING_RESEARCH.md`、`REWARD_ENGINE_VALIDATION.md` — 工具、优化和学习研究。
- `RESEARCH_LIMITATIONS.md`、`LIVE_MODEL_EXPERIMENT_BUDGET.md`、`SECURITY_VALIDATION.md`、`VALIDATION_RESULTS.md` — 费用边界、限制与工程证据。
- `EXPERIMENT_RESULTS.json` / `.csv`、`EVALUATION_DATASET_MANIFEST.json` 与 `evidence/planning-research-v2-ff08b5e/` — 原始研究记录。
- `screenshots/` — CI 和 Registry Pull 本机浏览器截图。
- `evidence/stage-deliverables/` — 保留的阶段证据包。

完整目录逐文件 SHA-256 见 `SHA256SUMS.txt`。