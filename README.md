# 全局思维引擎 Global Thinking Engine

> 一个不会只顺着你说的 AI Skill。
> 它会先检查你是否问错了问题，再寻找最强反方，最后给出明确建议、风险边界、验证方法和停止条件。

> **English**: A decision-quality reasoning engine that identifies the real question, challenges the preferred answer, and turns complex analysis into clear decisions and actionable next steps.

普通 AI 面对复杂问题时，容易给出"双方各有利弊"的安全答案，也可能顺着用户已有的倾向继续寻找理由。全局思维引擎不是思维模型展示器，而是一套受激活门禁、能力路由、证据检查、反方检验和行动闭环约束的推理系统。

它的目标不是替用户做决定，也不是保证答案永远正确，而是降低以下风险：

- 回答了表面问题，却没有找到真正问题；
- 堆砌大量模型，但没有改变结论；
- 顺着用户偏好，帮助用户合理化原有决定；
- 忽略基准率、替代解释、二阶后果和失败路径；
- 分析很多，却没有下一步、指标和停止条件；
- 在医疗、法律、金融等专业领域制造虚假确定性。

**当前版本：v6.0.0** ｜ 调用名：`thinking-engine` ｜ [English README](README_EN.md)

Official repository: https://github.com/Gerson369/global-thinking-engine
Author and maintainer: Gerson格森（GitHub: [Gerson369](https://github.com/Gerson369)）

---

## 为什么需要全局思维引擎

一个复杂问题想不清楚，往往不是因为缺少答案，而是因为：

1. **问错了问题** —— 把症状、手段或偏好当成了真正的问题；
2. **只找支持理由** —— 搜集的证据都在强化已有倾向；
3. **停在"各有利弊"** —— 没有明确倾向、成立条件和验证方法；
4. **分析与行动脱节** —— 结论无法转化为下一步、指标和停止条件。

全局思维引擎把这四类失败当作设计约束，而不是靠运气规避。

## 核心爆点

### 1. 它不会只顺着用户说

普通 AI 可能帮助用户为已有倾向寻找更多理由。全局思维引擎会主动寻找最强反方、替代解释、敏感假设和失败路径。

### 2. 它会先检查是否问错了问题

很多复杂问题一直想不清楚，不是因为缺少答案，而是一开始就把症状、手段或偏好当成了真正的问题。引擎在进入分析前先建立"决策简报"，分离事实、假设、价值观和未知项。

### 3. 它不满足于"各有利弊"

输出必须给出明确倾向、成立条件、最大风险、验证方法，以及什么情况下应该改变答案。

### 4. 它把分析转化为行动

当信息不足时，它优先设计低成本、可逆的小实验，并设置指标、更新条件和停止条件。

## 它如何工作

```mermaid
flowchart TD
    A[输入复杂问题] --> B[激活判断]
    B -->|简单任务| Z[直接回答 / 交给专业工具]
    B -->|需要深度分析| C[识别真正问题]
    C --> D[分类任务与环境]
    D --> E[选择最小充分能力集]
    E --> F[证据与不确定性检查]
    F --> G[最强反方与风险审查]
    G --> H[解决能力冲突]
    H --> I[输出明确结论]
    I --> J[给出实验、指标和停止条件]
```

引擎在每一步都受控运行：激活门禁决定是否需要分析；能力路由决定加载哪些能力；质量门禁在输出前检查证据分离、反方检验和行动闭环。

## 三层架构

| 层 | 规模 | 回答的问题 |
|---|---|---|
| 原子模型目录 | 120 个模型（12 类） | 有哪些工具 |
| Expert Core | 120 张证据导向的专家能力卡 | 什么时候用、怎么执行、怎么防误用 |
| Global Perspectives | 24 张按需加载的全球视角卡 | 现代分析方法容易忽略什么 |

此外还有专业交接规则：医疗、法律、金融、科学、技术与安全领域的当前证据和专业标准始终具有最高权威，引擎不制造专业领域的虚假确定性。

## 覆盖 12 类核心思维能力

全局思维引擎包含 120 个原子思维模型，覆盖 12 类推理与决策能力，包括第一性原理、奥卡姆剃刀、五个为什么、系统思维、贝叶斯更新、机会成本、第二序思维、博弈论、事前验尸、设计思维、费曼学习法等全球广为人知的方法。

| 类别 | 主要解决的问题 | 耳熟能详的代表方法 |
|---|---|---|
| 1. 清晰度与基础推理 | 问题到底是什么，概念边界在哪 | 第一性原理、奥卡姆剃刀、钢人论证、费曼解释法、地图不等于领土 |
| 2. 结构与诊断 | 怎么把问题拆开，原因藏在哪 | MECE、问题树、五个为什么、鱼骨图、二八法则 |
| 3. 系统与复杂性 | 各部分如何相互作用产生行为 | 系统思维、存量与流量、增强/平衡回路、杠杆点、Cynefin 框架 |
| 4. 因果与证据 | 证据到底支持什么结论 | 相关不等于因果、反事实推理、证伪、因果图 DAG、幸存者偏差 |
| 5. 概率与预测 | 未来有多不确定，怎么诚实表达 | 贝叶斯更新、基准率、外部视角、费米估算、情景规划、蒙特卡洛分析 |
| 6. 决策经济学 | 这个选择值不值 | 机会成本、期望值、信息价值、可逆与不可逆决策、安全边际 |
| 7. 时间与战略 | 今天的选择如何影响未来 | 第二序思维、复利、路径依赖、飞轮效应、护城河 |
| 8. 博弈与组织 | 别人会怎么反应，激励怎么设计 | 博弈论、激励机制、委托代理问题、信息不对称、BATNA、公地悲剧 |
| 9. 风险与对抗审查 | 什么地方会失败，谁来挑战结论 | 事前验尸、红队审查、FMEA、瑞士奶酪模型、肥尾风险 |
| 10. 执行与适应 | 怎么把计划变成学习循环 | OODA 循环、PDCA、构建—测量—学习、最小可行产品、看板与在制品限制 |
| 11. 创新与设计 | 需求和方案从哪里来 | 设计思维、双钻模型、Jobs to Be Done、TRIZ、SCAMPER、六顶思考帽 |
| 12. 学习与元认知 | 怎么真正掌握并迁移所学 | 元认知、费曼式解释、检索练习、间隔学习、刻意练习、认知负荷 |

每类只列出最有辨识度的代表方法。完整目录见 [`references/model-catalog.md`](references/model-catalog.md)。

## Expert Core 120：让模型真正可执行

原子思维模型回答"有哪些工具"，Expert Core 120 回答：

- 什么时候应该使用；
- 如何在真实问题中执行；
- 需要什么证据；
- 常见误用是什么；
- 应与哪些能力组合；
- 与其他能力冲突时如何处理；
- 什么新信息会改变判断。

准确地说，它是 **120 张证据导向的专家能力卡**（不是"120 位专家"或"120 个独立 AI 代理"）。每张卡都标注来源依据与证据等级（原始论文 / 权威综述 / 实践经典），来源账本共 112 条记录（见 [`references/expert-sources.md`](references/expert-sources.md)）。卡片分布在 20 个按需加载的分族文件中，只有被选中的族才会被读取。

## Global Perspectives 24：补上现代分析的盲区

这是一层**按需加载**的全球视角系统，用于补充现代分析工具容易忽略的：

- 价值与权利；
- 公平与合法性；
- 关系与照护责任；
- 历史结构；
- 文化与解释差异；
- 代际影响；
- 信息损失；
- 计算可行性；
- 持续存在的结构性矛盾。

其中包含全球较为熟悉的代表概念，例如：孙子战略中的势、时机与间接行动，知行合一，阴阳互补与转化，苏格拉底式审视，亚里士多德式实践智慧，权利与义务边界，结果与福利分析，罗尔斯的无知之幕，Ubuntu 关系人格，缘起与关系因果，多面真理与立场限制，解释学循环，长时段历史分析，代际责任，信息、熵与信号质量，计算可行性，辩证张力分析。

关于这一层的边界，项目有明确规则：

- 所有概念均可在 [`references/global-*.md`](references/global-perspectives-core-24.md) 与 [`references/global-sources.md`](references/global-sources.md) 中找到出处；
- 只有来源账本支持时才提及具体思想家姓名；
- 不把一张卡说成代表整个文明；
- 不使用"东方智慧对抗西方理性"之类简单二分；
- 不宣称这 24 张卡穷尽了世界哲学；
- 全球视角只在真正改变结论、护栏、利益相关者理解或验证方式时使用（普通分析默认 0 张，深度分析至多 2 张）。

## 适用场景

- 个人重要选择；
- 职业与成长决策；
- 商业与产品决策；
- 战略与竞争；
- 复杂系统诊断；
- 预测与风险；
- 团队、激励与组织问题；
- 学习、行为改变与复盘；
- 公平、权利和利益相关者冲突；
- 需要低成本验证方案的问题。

一些普通人可以理解的例子：

- 要不要换工作；
- 是否应该搬到公司附近；
- 一个已经投入半年的项目还要不要继续；
- 应该继续扩展产品数量，还是集中打磨少数核心产品；
- 某项指标下降，到底是平台问题、内容问题还是样本问题；
- 一个计划应该直接执行，还是先做两周实验。

## 不适合使用

以下任务**不应默认启用**本引擎（激活门禁会直接放行）：

- 简单事实查询；
- 翻译；
- 改写；
- 常规总结；
- 确定性计算；
- 已有明确流程的文件生产；
- 更专业的 Skill 可以直接执行的任务。

真正成熟的推理系统，不是对所有问题深度分析，而是知道什么时候直接回答、什么时候交给专业工具。

## 快速开始

**一键安装（推荐）**

Linux / macOS / WSL / Git Bash：

```bash
curl -fsSL https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.sh | bash
```

Windows PowerShell：

```powershell
irm https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.ps1 | iex
```

**先检查再执行（更稳妥）**

Linux / macOS：

```bash
curl -fsSLO https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.sh
cat install.sh
bash install.sh
```

Windows PowerShell：

```powershell
Invoke-WebRequest `
  https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.ps1 `
  -OutFile install.ps1

Get-Content .\install.ps1
.\install.ps1
```

**安装脚本做什么**

- 默认安装最新正式 Release（忽略草稿和预发布）；用 `SKILL_VERSION=v6.0.0 bash install.sh`（Windows：`$env:SKILL_VERSION="v6.0.0"`）严格安装指定版本，版本不存在时直接报错，不会静默改装其他版本；
- 下载 Release 中的 `SHA256SUMS` 并校验 ZIP 的 SHA-256，不一致立即中止（哈希校验失败不会动已有安装）；若 Release 未提供 `SHA256SUMS`，则明确提示"仅做结构校验"；
- 解压前检查 ZIP 无绝对路径、无 `../` 路径穿越、只有单一 `thinking-engine/` 根目录；解压后检查 `SKILL.md` 的 `name` 为 `thinking-engine`、`VERSION` 与 Release 标签一致；
- 全部校验通过后才写入安装目录；已有旧版本时先备份、校验成功后替换并清理备份，失败时自动恢复旧版本；
- 不使用 sudo、不要求管理员权限、不改 Shell 配置、不动系统目录，只操作 `thinking-engine` 自己的目录；临时目录退出时自动清理。

安装目录优先级：`SKILL_DIR` > `CODEX_HOME/skills` > 默认 `~/.codex/skills`（最终路径为其中的 `thinking-engine/` 子目录）。安装结束会输出实际版本、安装目录、是否替换了旧版本、是否发生过回滚。

依赖：curl/wget + unzip 或 python（Windows PowerShell 无额外依赖）。

**卸载**

```bash
rm -rf ~/.codex/skills/thinking-engine
```

或删除你自定义的 `SKILL_DIR` / `CODEX_HOME/skills` 下的 `thinking-engine` 子目录。**不要删除整个 skills 目录。**

**手动安装**

1. 从 [GitHub Releases](../../releases) 下载 `thinking-engine-v6.0.0.zip`（可对照 Release 附件 `SHA256SUMS` 核验）；
2. 解压后确认只有一个 `thinking-engine` 目录；
3. 请按照当前 Codex Skills 安装文档导入该目录（不同宿主环境的 Skill 目录以官方文档为准，本项目不猜测具体路径）；
4. 安装后即可通过调用名 `thinking-engine` 使用。

## 调用示例

显式调用：

```
Use $thinking-engine to 分析这个决定，先识别真正问题，再给出明确结论、最强反方、风险边界和下一步验证方案。
```

一个普通人的测试问题：

```
每月多花1300元，把单程通勤从70分钟缩短到20分钟，值得吗？
请比较继续住、直接搬家和低成本验证方案，并给出明确建议、更新条件和停止条件。
```

## 项目结构

```
├── SKILL.md                 # 技能主控文件（激活门禁、工作流程、质量门禁）
├── VERSION                  # 当前版本号
├── LICENSE                  # MPL-2.0 许可证全文
├── AUTHORS.md               # 作者与维护者信息
├── CITATION.cff             # 学术引用格式（CFF 1.2.0）
├── TRADEMARKS.md            # 品牌与名称使用边界
├── SOURCE_AUDIT.md          # 来源与版权审核记录
├── CHANGELOG.md             # 版本变更记录
├── AUDIT_REPORT.md          # 最新包审计报告
├── README.md / README_EN.md # 项目说明
├── install.sh / install.ps1 # 一键安装脚本（Linux/macOS / Windows）
├── agents/openai.yaml       # 宿主界面元数据
├── assets/icon.svg          # 图标
├── references/              # 39 个参考文件
│   ├── model-catalog.md             # 120 个原子模型目录（12 类）
│   ├── expert-core-120.md           # Expert Core 统一索引
│   ├── expert-*-##.md               # 20 个专家分族文件（E001–E120）
│   ├── expert-sources.md            # 112 条专家来源账本
│   ├── global-perspectives-core-24.md  # 全球视角索引
│   ├── global-*-##.md               # 4 个全球视角分族文件（G001–G024）
│   ├── global-sources.md            # 24 条全球视角来源账本
│   ├── routing-matrix.md            # 问题到能力路由
│   ├── output-formats.md            # 输出模式
│   └── quality-gates.md             # 质量门禁
├── evals/cases.yaml         # 47 例行为评测套件
└── scripts/                 # 4 个确定性校验脚本
```

## 验证与质量门禁

包内自带四项确定性校验，可在本地复现（需要 Python 3 与 PyYAML）：

```bash
python scripts/audit_skill.py                # 结构审计：编号连续性、字段完整性、版本一致性
python scripts/semantic_reference_check.py   # 语义交叉引用：E/M/G 引用须与邻近文字含义一致
python scripts/regression_check.py           # 路由与激活回归：39 条路由规则与安全控制
python scripts/eval_suite_check.py           # 行为评测套件结构与覆盖检查
```

当前 v6.0.0 包上述四项校验及 Python 编译检查全部 PASS，详见 [`AUDIT_REPORT.md`](AUDIT_REPORT.md)。

需要说明：行为评测脚本验证了用例结构与覆盖，**不等于**所有真实模型输出已经完成长期实证评估。

## 当前版本与变更

当前版本 **v6.0.0**（2026-07-24）。本版重点：新增 Global Perspectives 24 层、激活门禁、专业交接规则、父子能力去重、语义交叉引用校验、47 例行为评测套件、结论优先的自然输出。完整历史见 [`CHANGELOG.md`](CHANGELOG.md)。

## 已知限制

- 24 张全球视角卡是精选的可用视角，不是世界哲学通史；
- 来源收录建立谱系和边界，不使规范类或历史类框架具有普遍预测力；
- 行为评测用例仍需周期性针对真实模型输出运行，以获得实证质量评分；
- 能力路由本质上是判断任务，控制机制只能降低、不能消除选择失误；
- 医疗、法律、金融、科学与技术领域的当前证据须另行获取，本引擎不替代专业人士。

## 开源许可证

本项目核心文件依据 [Mozilla Public License 2.0（MPL-2.0）](LICENSE)开源。

你可以使用、修改、分发和进行商业使用；如果修改了受 MPL-2.0 覆盖的文件并对外分发，需要按照 MPL-2.0 继续公开相关修改文件。

项目名称、Logo 和官方品牌身份不包含在软件许可证授予的商标权中。衍生项目不得冒充官方版本，也不得暗示获得作者或官方仓库背书（详见 [`TRADEMARKS.md`](TRADEMARKS.md)）。

完整条款见 [`LICENSE`](LICENSE)。

## 来源说明

本项目站在大量公开思想传统之上：系统动力学（Forrester、Meadows）、判断与决策研究（Kahneman、Tversky、Tetlock）、决策分析（Raiffa）、博弈论（von Neumann）、竞争战略（Porter）、约束理论（Goldratt），以及《孙子兵法》《中庸》、王阳明、柏拉图、亚里士多德、康德、密尔、罗尔斯、Ubuntu 伦理学、佛教与耆那教哲学、伽达默尔、布罗代尔、香农、图灵、黑格尔等谱系。完整清单见 [`references/source-map.md`](references/source-map.md)、[`references/expert-sources.md`](references/expert-sources.md) 与 [`references/global-sources.md`](references/global-sources.md)。收录只代表影响力和适用性，不代表普适有效性。

对以上来源的引用方式与版权审核记录见 [`SOURCE_AUDIT.md`](SOURCE_AUDIT.md)；作者信息见 [`AUTHORS.md`](AUTHORS.md)；引用格式见 [`CITATION.cff`](CITATION.cff)。
