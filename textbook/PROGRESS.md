# 进度与约定（逐讲完成，完成一讲再进入下一讲）

## 讲次编号（图号前缀 = 讲次）

| 讲 | 源 PDF | 目录 | 状态 |
|---|---|---|---|
| 01 | A00-01 Landing Zone | chapters/A00-01 | ✅ 完成（22 页，6 张实拍，5 图，Terraform test 5/5） |
| 02 | A01-01 Well-Architected 与可靠性 | chapters/A01-01 | ✅ 完成（17 页，4 张实拍，5 图，unittest 8/8，terraform test 6/6，真实 plan） |
| 03 | A02-01 VPC 路由与 NACL | chapters/A02-01 | ✅ 完成（15 页，6 张实拍，6 图，unittest 9/9，terraform test 6/6，真实 plan） |
| 04 | A02-02 Security Group | chapters/A02-02 | ✅ 完成（12 页，5 张实拍，4 图，unittest 5/5，terraform test 6/6，真实 plan；sgaudit 已对真实账户运行） |
| 05 | A02-03 DNS 与 Endpoint | chapters/A02-03 | ✅ 完成（12 页，3 张实拍，4 图，layers 探针对真实端点实测，terraform test 4/4，真实 plan） |
| 06 | A03-01 IAM 评估与 STS | chapters/A03-01 | 待做 |
| 07 | A03-02 Federation / KMS / Secrets | chapters/A03-02 | 待做 |
| 08 | A04-01 CloudWatch Metrics & Alarms | chapters/A04-01 | 待做 |
| 09 | A04-02 Logs Insights & EventBridge | chapters/A04-02 | 待做 |
| 10 | A05-01 SSM 运维与只读自动化 | chapters/A05-01 | 待做 |
| 11 | A06-01 CloudTrail & Config | chapters/A06-01 | 待做 |
| 12 | A06-02 Security Hub / GuardDuty / 数据保护 | chapters/A06-02 | 待做 |
| 13 | A07-01 Backup / Restore / DR | chapters/A07-01 | 待做 |
| 14 | A08-01 Incident Response & RCA | chapters/A08-01 | 待做 |
| 15 | A09-01 Terraform Plan / State / 模块 | chapters/A09-01 | 待做 |
| 16 | A09-02 Remote State / OIDC / Drift | chapters/A09-02 | 待做 |
| 17 | A10-01 TGW / VPN / 企业 DNS | chapters/A10-01 | 待做 |
| 18 | A10-02 Control Tower / AFT / LZA | chapters/A10-02 | 待做 |
| 19 | FIN-01 FinOps 成本回收 | chapters/FIN-01 | 待做 |

## 每讲流程

1. 提取原 PDF 文字（pypdf，UTF-8）→ 通读，列出技术错误与过时点。
2. 用 AWS 官方文档 / Terraform Registry 核对关键事实（版本、字段、限制、默认值）。
3. 控制台只读截图：注入脱敏 + zoom 脚本 → 截图 → `tools/shot.py` 裁剪。不点任何创建/启用按钮。
4. 实验工程：Terraform（`fmt`/`validate`/`test` + mock provider）、只读脚本，真实执行并把输出写进教材。
5. `figures/figs.py` 画机制图 / 架构图。
6. 写 `chapter.md`：章首页 → 机制 → 决策 → 实操 → 验收 → 故障 → 练习与答案 → 要点 → 参考资料。
7. `python tools/build.py <id>` → 看联系表 → `tools/pages.py` 两页一图逐页审阅 → 修正 → 重建。

## 环境备忘

- AWS：只读。账户 ID 在截图/输出中替换为 111122223333，别名替换为 cloudops-lab。
- Terraform：使用私有 CLI 配置 `TF_CLI_CONFIG_FILE=<scratchpad>/terraformrc`（用户全局配置指向不存在的 D:/tf-plugin-cache）。
- 浏览器窗口若被最小化，截图会超时：用 `tools/edge_window.ps1 -Mode bottom` 恢复并置于底层（不抢焦点）。
- 控制台 zoom 后 `zoom` 动作的区域坐标以约 1400 宽为界；整屏截图用 `screenshot scale=1`。
- 离开填过表单的控制台页面前先执行 JS 去掉 beforeunload，避免原生对话框卡住浏览器。
- Git Bash 调 AWS CLI 传 `/aws/...` 之类参数时设 `MSYS_NO_PATHCONV=1`。
- Lambda 控制台 2026 起称 “Event Function”；运行时选 python3.14；账户 Lambda 并发配额为 10。
- 脱敏脚本必须用 `tools/console_prep.js`（遍历 shadow DOM 与同源 iframe，每 300ms 重扫）；旧版只扫主文档会漏掉 Owner ID。
- 默认 VPC（us-east-1）：vpc-0a891659a4b172ecd、主路由表 rtb-07cdae98c2171a114、默认 NACL acl-0a6ad3dfff164f944、IGW igw-006c0b467e462eb9a。
- 版式：例题/实验/故障卡标题由 build.py 生成真实 div.box-title；不要再用 .opener.newpage（易产生空白页）。
- terraform test 断言计算属性（资源 ID）时，在 mock_provider 中加 `override_during = plan` 并为相应资源写 mock_resource 默认值。
- 所有讲完成后需用最新 tools 统一重建一遍（01、02 讲是在 box-title 改动前构建的）。
