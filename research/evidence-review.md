# 论文主张与证据审查

> Navigation update (2026-11-29): methodology files were renumbered from 4.x to 3.x. Links now point to the current files; section numbers and quotations below retain the reviewed snapshot.

审查于 2026 年 11 月 27 日进行。快照为 `docs/thesis-terminology-review` 分支的 `6e98c32`。在同一上下文单独执行 evidence 审查。范围为前置页、第 1–3 章共 53 份 Markdown，以及图表、图注和三个 SVG 中的相关主张。来源包括项目参考文献、文献笔记、可访问的作者材料、ACL 官方摘要和已确认的词汇表。[审查要求](../.agents/docs/thesis.md#review-requirements) · [参考文献](../references/references.md) · [研究条件](../.agents/docs/glossary.md#study-conditions) · [研究一致性报告](alignment-review.md)

**先修正 Le-Anh 等人的文献链接，补齐第 2.1 节的参考文献条目，并收紧 E2E 通过率的解释。** 已取得部分官方摘要和作者项目材料。arXiv、ACL 主站、OpenReview、Claude Code Docs、Anthropic 研究页和 ACM Queue 的访问请求遇到 403。下面逐项标明核对到的证据及仍缺的资料。

## 发现与待办

### CE-001 Le-Anh 等人的参考文献链接指向另一篇文章

**重大 · 已确认，所列链接不支持该主张。** §2.3.2 正文和表 2.3 引用 Le-Anh 等人关于外部库检索的工作。参考文献第 73 行链接到 `2026.emnlp-main.433`，官方目录将其列为 *Read the Paper, Write the Code: Agentic Reproduction of Social-Science Results*。目标论文是 `2026.findings-emnlp.433`，项目来源笔记已使用这个编号。目标论文的官方摘要支持「在所用基准中改善功能正确性」这一有范围的表述。[§2.3.2，第 5、18 行](../chapters/ch02-literature-review/2.3.2-existing-approaches-and-empirical-evidence.md) · [参考文献，第 73 行](../references/references.md) · [项目来源笔记](../references/ch02/2.3-software-quality/empirical-evidence/le-anh-et-al-2026-cross-repository-graph-retrieval.md) · [现有链接](https://aclanthology.org/2026.emnlp-main.433/) · [正确条目](https://aclanthology.org/2026.findings-emnlp.433/)

- [ ] 修正参考文献链接。精确的模型、测试集、年度和数字须以目标论文相应版本为准。

### CE-002 部分正文引文缺少正式参考文献条目

**重大 · 已确认，正式来源记录缺失。** §1.1 有 Lyu et al. (2025)。§2.1.2–2.1.4 及 §2.4 重用的引文中，Schulhoff (2025)、prompt taxonomy 的 Liu (2026)、Mei (2025)、Anthropic (2025) context engineering、Lulla (2026)、Hashimoto (2026)、Young (2025)、Lopopolo (2026) 和 Trivedy (2026a、2026b) 均未在当前参考文献中找到对应作品。其中多篇有候选来源笔记。当前参考文献已有的 Liu (2026) 是 CompactionBench。§2.1.3 的 Claude Code 记忆文档写作 Anthropic (n.d.)，文末条目则标为 n.d.-b。[§1.1，第 3 行](../chapters/ch01-introduction/1.1-research-background.md) · [§2.1.2，第 5–9 行](../chapters/ch02-literature-review/2.1.2-prompt-engineering.md) · [§2.1.3，第 5–13 行](../chapters/ch02-literature-review/2.1.3-context-engineering.md) · [§2.1.4，第 5–39 行](../chapters/ch02-literature-review/2.1.4-harness-engineering.md) · [第 2.1 节来源索引](../references/ch02/2.1-agent-engineering/README.md) · [参考文献](../references/references.md)

- [ ] 查清 Lyu 的原始作品并按实际证据修订。核验其余候选的正式作者、年份、题名及版本，再补条目和 a/b 后缀。对两篇首作者姓氏同为 Liu 的 2026 年作品，按选用引文格式核对是否需要用名字缩写区分。

### CE-003 研究缺口的措辞需要和证据范围对应

**重大 · 待进一步核验。** §2.2.3、§2.3.3、§2.4.3 对已讨论研究的比较对象、指标和场景有具体限定。§1.2 的 `limited direct evidence` 容易被理解为全领域判断。现有本地文献地图说明所选研究各自能回答什么，缺少足以评估广泛检索覆盖率的记录。[§1.2，第 3–5 行](../chapters/ch01-introduction/1.2-problem-statement.md) · [§2.2.3，第 3 行](../chapters/ch02-literature-review/2.2.3-research-gap-and-evaluation-rationale.md) · [§2.3.3，第 3 行](../chapters/ch02-literature-review/2.3.3-research-gap-and-evaluation-rationale.md) · [§2.4.3，第 3 行](../chapters/ch02-literature-review/2.4.3-research-gap-and-evaluation-rationale.md)

- [ ] 将缺口限定在已审阅文献与本研究的具体比较。需要扩大判断范围时，记录检索来源、搜索边界和纳入标准。

### CE-004 E2E 报告与满足需求之间还隔着脚本有效性

**重大 · 已确认，指标定义仅部分支持较强解读。** §4.3.2 写最终通过率 `shows whether an implementation satisfies the task-specific cases`。§4.2.2 实际根据任务 JSON 的全部适用用例和生成脚本的最终报告计算。§2.3.3 也已指出脚本可能漏测规定行为。最终报告可支持对通过记录的描述。断言实现满足每条要求，还需要用例和脚本正确对应的证据。[§4.3.2，第 3 行](../chapters/ch03-research-methodology/3.3.2-construct-validity.md) · [§4.2.2，第 9–13 行](../chapters/ch03-research-methodology/3.2.2-code-quality-metrics.md) · [§2.3.3，第 5–7 行](../chapters/ch02-literature-review/2.3.3-research-gap-and-evaluation-rationale.md)

- [ ] 把结论限定为最终报告中的通过情况。保留脚本覆盖、用例翻译准确性与缺陷追踪各自的边界。关联 [AL-005](alignment-review.md#al-005-rq2-的摘要指标与解释超出实际观测) 和 [TA-005](terminology-review.md#ta-005-质量指标名称与方法定义不一致)。

### CE-005 研究条件得到作者确认，实际执行仍待研究记录核验

**重大 · 定义缺项已确认，执行事实待核。** 词汇表确认 Baseline 直接使用原生 Claude Code CLI，Trade-Harness 在完全隔离的 sandbox 中配置于原生 CLI 之上。方法的条件表和步骤省略 sandbox。§4.1.4 将实验叙述为已执行，稿内的计划与定义不足以核验每个任务的条件、工具配置、三轮规则或执行结果。本次未依赖原始企业记录。[研究条件](../.agents/docs/glossary.md#study-conditions) · [§4.1.3，第 7–21、35 行](../chapters/ch03-research-methodology/3.1.3-research-variables.md) · [§4.1.4，第 3–10 行](../chapters/ch03-research-methodology/3.1.4-experimental-procedure.md)

- [ ] 补齐两组获确认的定义。以获授权的配置摘要、任务分配和测试记录核验执行叙述，记录重要偏离及其适用范围。关联 [AL-001](alignment-review.md#al-001-实验条件在研究设计与执行说明中缺一项) 和 [AL-006](alignment-review.md#al-006-研究进度在摘要与方法章中使用了不同状态)。

### CE-006 Agentless 数字需要固定版本

**重大 · 三阶段机制得到作者资料支持，稿内数字待全文核验。** §2.2.2 和 §2.4.2 使用 SWE-bench Lite 的 96/300 与每个 issue $0.70。§2.4.2 和本地文献地图指向 arXiv v2，§2.2.2 与参考文献没有锁定版本。作者项目 README 的 *News* 列出早期版的 82 修复和 $0.34/issue，以及其他配置的 40.7% Lite solve rate。这些按版本不同的数字要求引用与结果绑定。[§2.2.2，第 7 行](../chapters/ch02-literature-review/2.2.2-existing-approaches-and-empirical-evidence.md) · [§2.4.2，第 11、31 行](../chapters/ch02-literature-review/2.4.2-existing-approaches-and-empirical-evidence.md) · [参考文献，第 135 行](../references/references.md) · [作者项目说明，第 17–28 行](https://github.com/OpenAutoCoder/Agentless/blob/main/README.md#-news) · [论文 v2](https://arxiv.org/abs/2407.01489v2)

- [ ] 取得 v2 正文，对照报告表、配置、解决数与成本分母。统一各章引文，保留 benchmark 的解释范围。

### CE-007 交付效率综述的一句话把不确定估计说得过实

**轻微 · 稿内证据与总结的强度差异已确认，原数值待核。** §2.2.2 对 Paradis 等人明确写出校正估计约少 21% 时间但区间包含零，随后以 `These experiments show` 统括 Peng 和 Paradis 两项研究。总结可以分别保留有统计支持的任务比较和另一个带较大不确定性的估计，同时定义时间结果的分母。[§2.2.2，第 3–5 行](../chapters/ch02-literature-review/2.2.2-existing-approaches-and-empirical-evidence.md) · [本地证据图](../references/ch02/2.2-delivery-efficiency/evidence-map.md)

- [ ] 核对 Peng 与 Paradis 的原文估计、对照、置信区间及所用模型。逐项表述后再综合。

### CE-008 Token 定价泛述缺少适用版本

**轻微 · 必要来源尚缺。** §1.2.3 和 §2.4.1 讨论 input、output 和缓存计费。论文的可观察成本是企业 gateway 记录的 USD，而方法未说明缓存相关字段的实际计费口径。[§1.2.3，第 3 行](../chapters/ch01-introduction/1.2.3-computational-cost-and-inefficient-context-utilization.md) · [§2.4.1，第 33、37 行](../chapters/ch02-literature-review/2.4.1-sources-of-token-consumption-in-agent-assisted-development.md) · [§4.2.4.4，第 3–5 行](../chapters/ch03-research-methodology/3.2.4.4-enterprise-llm-gateway-logs.md)

- [ ] 为具体定价描述补适用版本的官方来源，或把叙述收束为与本研究直接有关的记录 token 数和已记录费用。任何缓存分项解释都需要相应字段支持。

## 主张核对记录

每行为一组可追踪的主张，便于按段落复核。状态适用于该行指明的范围。官方摘要可支持限定在摘要所述的结论。正文表格、实验细节和精确数值仍需原文对应位置。

| 编号与类型 | 正文主张与位置 | 来源、核对状态及待办 |
| --- | --- | --- |
| V01 · 本研究定义 | 两组使用同一 CLI，实验组另加 Trade-Harness 配置。前置页、§1.5.2、§4.1.3、§4.1.4。[摘要](../front-matter.md) · [§4.1.3，第 7–21 行](../chapters/ch03-research-methodology/3.1.3-research-variables.md) | **部分支持。** 词汇表确认两组定义。正文完整定义遗漏实验条件的 sandbox。见 CE-005。[词汇表](../.agents/docs/glossary.md#study-conditions) |
| V02 · 背景主张 | LLM 广泛用于软件工程、Lyu 对工具流行的描述、自然语言生成代码。§1.1 第 3 行。[§1.1](../chapters/ch01-introduction/1.1-research-background.md) | **证据缺失。** Lyu 对应条目未找到。工具能力与使用普及度需要各自证据。见 CE-002。 |
| V03 · 实现与人机协作 | 代码代理检索、改文件和执行测试，ReAct 循环，开发者审查。§1.1 第 5–7 行、§1.1.1 第 3–7 行、§2.1.1 第 3–17 行及图 2.1。[§1.1.1](../chapters/ch01-introduction/1.1.1-agentic-ai-in-software-engineering.md) · [§2.1.1](../chapters/ch02-literature-review/2.1.1-llm-based-agent-execution-model.md) | **部分支持。** SWE-agent 作者说明支持模型通过工具处理仓库任务。ReAct 作者仓库的 *Experiments* 确认列举的实验为问答与交互任务，代码任务类比为作者示意。Anthropic 的 workflow 定义、Takerngsaksiri 的人类干预和 Huang 的反馈细节未取得全文。[SWE-agent](https://github.com/SWE-agent/SWE-agent#readme) · [ReAct 实验与实现](https://github.com/ysymyth/ReAct#experiments) |
| V04 · 机制与设计理由 | 上下文可被压缩、跨会话保留有限、执行可能变化，编排协调任务与验证。§1.1.2–1.1.3。[§1.1.2，第 3–7 行](../chapters/ch01-introduction/1.1.2-inherent-llm-constraints-in-autonomous-agent-workflows.md) · [§1.1.3，第 3–18 行](../chapters/ch01-introduction/1.1.3-trade-harness-as-an-agent-orchestration-workflow.md) | **部分支持。** Liu 2024 官方摘要支持信息位置会影响使用效果。Packer、Liu 2025、Acharya 和多代理非必要性的来源待核。表 1.1 是作者分类。[Liu 官方摘要](https://aclanthology.org/2024.tacl-1.9/) |
| V05 · 研究问题与设计理由 | 编排可能改变交付、质量和资源用量。§1.2–1.2.3 的研究动机和限定。[§1.2](../chapters/ch01-introduction/1.2-problem-statement.md) · [§1.2.1](../chapters/ch01-introduction/1.2.1-lack-of-workflow-orchestration-in-ai-assisted-development.md) · [§1.2.2](../chapters/ch01-introduction/1.2.2-stateless-execution-and-deficient-memory-retention.md) · [§1.2.3](../chapters/ch01-introduction/1.2.3-computational-cost-and-inefficient-context-utilization.md) | **待核。** Peng、Corso、Otten、Eghbali、Packer 和 Fan 的原文待核。当前可将机制放在待评价的研究动机，缺口措辞见 CE-003，计费见 CE-008。 |
| V06 · 文献定义 | Prompt engineering 定义、58 种文本技巧、MMLU 上不同提示的排序、Liu 四维度。§2.1.2 第 5–9 行和表 2.1。[§2.1.2](../chapters/ch02-literature-review/2.1.2-prompt-engineering.md) · [表 2.1，第 15–21 行](../chapters/ch02-literature-review/2.1.4-harness-engineering.md) | **待核。** 候选笔记定位 Schulhoff 与 Liu 的作品。待核 58 的分类范围、MMLU 抽样和原表、taxonomy 小节。登录案例是示例。[提示工程来源](../references/ch02/2.1-agent-engineering/prompt-engineering/) |
| V07 · 文献定义与研究发现 | Context engineering 三组成部分、prompt 与 context 的重叠、压缩及外部记忆。§2.1.3 第 5–9 行、表 2.1。[§2.1.3](../chapters/ch02-literature-review/2.1.3-context-engineering.md) | **待核。** Mei 与 Anthropic 的原始定义和边界待核。Liu 2024 的位置效应单独见 V09。[上下文工程来源](../references/ch02/2.1-agent-engineering/context-engineering/) |
| V08 · 实证数字与产品能力 | Lulla 的 124 项 PR、十个仓库、28.64% 和 16.58%；Gloaguen 的成功率与推理成本；Claude Code 指令是上下文指导。§2.1.3 第 11–15 行，§2.4.1 第 17、28 行，表 2.5。[§2.1.3](../chapters/ch02-literature-review/2.1.3-context-engineering.md) · [§2.4.1](../chapters/ch02-literature-review/2.4.1-sources-of-token-consumption-in-agent-assisted-development.md) · [表 2.5](../chapters/ch02-literature-review/2.4.2-existing-approaches-and-empirical-evidence.md) | **待核。** 本地记录仅为索引。按 §2.1.3 草稿提示核 Lulla Table 1、§3.1.8，核 Gloaguen v3 的聚合口径和 Claude Code Docs 对应版本。[Lulla](../references/ch02/2.1-agent-engineering/context-engineering/lulla-et-al-2026-agents-md-efficiency.md) · [Gloaguen](../references/ch02/2.1-agent-engineering/context-engineering/gloaguen-et-al-2026-evaluating-agents-md.md) |
| V09 · 实证发现 | Liu 2024 在问答和键值检索中观察到信息位于中间时表现常下降。§2.1.3 第 7 行，§2.3.1 第 7 行。[§2.1.3](../chapters/ch02-literature-review/2.1.3-context-engineering.md) · [§2.3.1](../chapters/ch02-literature-review/2.3.1-context-continuity-and-risks-to-agent-assisted-code.md) | **支持，限官方摘要。** 作者明确指出任务、位置效应和方向。完整实验条件待全文。[ACL 摘要](https://aclanthology.org/2024.tacl-1.9/) |
| V10 · 实证发现 | RepoCoder 的迭代检索优于 in-file 和简单检索。§2.1.3 第 11 行、§2.3.2 第 3 行。[§2.1.3](../chapters/ch02-literature-review/2.1.3-context-engineering.md) · [§2.3.2](../chapters/ch02-literature-review/2.3.2-existing-approaches-and-empirical-evidence.md) | **支持，限官方摘要。** 作者明确给出两个对照和方向，场景为代码补全。[ACL 摘要](https://aclanthology.org/2023.emnlp-main.151/) |
| V11 · 行业实践及单项数字 | 原生 harness、Hashimoto、Anthropic 长任务、OpenAI 约束和 LangChain 的 52.8→66.5。§2.1.4 第 5–37 行。[§2.1.4](../chapters/ch02-literature-review/2.1.4-harness-engineering.md) | **待核。** 分别找原文中的功能定义、实验流程、控制条件与 Terminal Bench 2.0 结果。六层是本研究的框架，实际采用仍需研究配置依据。见 CE-002、CE-005。[来源索引](../references/ch02/2.1-agent-engineering/README.md) |
| V12 · 实证发现 | Otten 的 91/72、Chou 的 11 人及 33.4%、Bjarnason 的温度零、Bouzenia 的 120 条轨迹。§2.2.1 第 5–7 行。[§2.2.1](../chapters/ch02-literature-review/2.2.1-workflow-coordination-and-delivery-efficiency.md) | **待核。** 项目证据图有来源和分母，原文中的样本、活动定义及适用范围仍待查。[证据图](../references/ch02/2.2-delivery-efficiency/evidence-map.md) |
| V13 · 实证发现 | Tang 对 20,574 次会话的观察，已观察到解决的错位事件多需用户显式纠正。§2.2.1 第 5 行。[§2.2.1](../chapters/ch02-literature-review/2.2.1-workflow-coordination-and-delivery-efficiency.md) | **支持，限官方摘要。** 摘要给出会话数及可见解决中 91.49% 的分母。正文保持了这一限定。[ACL 摘要](https://aclanthology.org/2026.emnlp-main.1011/) |
| V14 · 实证发现 | Peng 的 55.8%，Paradis 的 96 人和约 21%，Becker 的 246 issues、16 人和慢 19%。§2.2.2 第 3–5 行及表 2.2，§2.5 第 3 行重用 Becker。[§2.2.2](../chapters/ch02-literature-review/2.2.2-existing-approaches-and-empirical-evidence.md) · [§2.5](../chapters/ch02-literature-review/2.5-literature-synthesis.md) | **待核。** 按实验的计时边界、报告估计及区间查原表。需区分使用 AI 的效应、主动时间和 Jira 经过时间。见 CE-007。[证据图](../references/ch02/2.2-delivery-efficiency/evidence-map.md) |
| V15 · 实现与实证数字 | Agentless 的三阶段与 96/300、$0.70。§2.2.2 第 7 行、表 2.2、§2.4.2 第 11 行和表 2.5、§2.5 第 5 行。[§2.2.2](../chapters/ch02-literature-review/2.2.2-existing-approaches-and-empirical-evidence.md) · [§2.4.2](../chapters/ch02-literature-review/2.4.2-existing-approaches-and-empirical-evidence.md) | **部分支持。** 作者项目说明的 *About* 支持三个阶段。数值按 v2 待查。见 CE-006。[作者实现](https://github.com/OpenAutoCoder/Agentless#-about) |
| V16 · 实证发现 | Chen 的 20 人与 25.1、12.5、27.9 分钟，Song 的协作时间、Murphy-Hill 的约 24% PR。§2.2.2 第 9–11 行和表 2.2。[§2.2.2](../chapters/ch02-literature-review/2.2.2-existing-approaches-and-empirical-evidence.md) | **待核。** 核 Chen 成功任务的活动定义、Song v4 的修订及 Murphy-Hill 的估计与观察窗口。[证据图](../references/ch02/2.2-delivery-efficiency/evidence-map.md) |
| V17 · 测量理由与研究缺口 | SPACE 的多维度论述与 lead time 选取，三类缺口及综合。§2.2.3、§2.3.3、§2.4.3、§2.5。[§2.2.3](../chapters/ch02-literature-review/2.2.3-research-gap-and-evaluation-rationale.md) · [§2.3.3](../chapters/ch02-literature-review/2.3.3-research-gap-and-evaluation-rationale.md) · [§2.4.3](../chapters/ch02-literature-review/2.4.3-research-gap-and-evaluation-rationale.md) · [§2.5](../chapters/ch02-literature-review/2.5-literature-synthesis.md) | **部分支持。** 正文解释与 Jira 方法终点可交叉核对。SPACE 原文、其他来源的检索覆盖和实际测量应用待核。见 CE-003。 |
| V18 · 实证发现 | Du 在包括编码的任务中观察到即使检索正确，较长上下文仍可能降低表现。§2.3.1 第 7 行。[§2.3.1](../chapters/ch02-literature-review/2.3.1-context-continuity-and-risks-to-agent-assisted-code.md) | **支持，限官方摘要。** 摘要明确说明实验控制与范围。[ACL 摘要](https://aclanthology.org/2025.findings-emnlp.1264/) |
| V19 · 实证发现与产品能力 | Raju 的 100 任务和 64k、Claude Code 压缩和记忆机制、Z. Wang 的 126 条约束和最高 28.6%、Mehtiyev 的额外约两次调用。§2.3.1 第 7–11、19 行，§2.4.1 第 35 行。[§2.3.1](../chapters/ch02-literature-review/2.3.1-context-continuity-and-risks-to-agent-assisted-code.md) · [§2.4.1](../chapters/ch02-literature-review/2.4.1-sources-of-token-consumption-in-agent-assisted-development.md) | **待核。** 按预印本版本核样本、设置与结果。按研究使用的 CLI 版本核产品能力。Y. Wang 的综述与 Z. Wang 的实验分开查。[质量文献图](../references/ch02/2.3-software-quality/reference-map.md) |
| V20 · 文献分类 | Y. Wang 区分压缩中信息丢失与压缩后访问失败。§2.3.1 第 9 行。[§2.3.1](../chapters/ch02-literature-review/2.3.1-context-continuity-and-risks-to-agent-assisted-code.md) | **支持，限官方摘要。** 摘要列出这两种失败模式。[ACL 摘要](https://aclanthology.org/2026.emnlp-main.2396/) |
| V21 · 实证发现 | KC & Budathoki 固定部分仓库状态，交接上下文降低接手 events 20–59% 和累计 prompt tokens 42–63%，解决率影响较小且随模型而变。§2.3.1 第 11 行及图 2.2，§2.3.2 第 7 行和表 2.3，§2.4.1 第 19 行，§2.4.2 第 9 行和表 2.5，§2.5 第 3 行。[§2.3.1](../chapters/ch02-literature-review/2.3.1-context-continuity-and-risks-to-agent-assisted-code.md) · [§2.3.2](../chapters/ch02-literature-review/2.3.2-existing-approaches-and-empirical-evidence.md) · [§2.4.2](../chapters/ch02-literature-review/2.4.2-existing-approaches-and-empirical-evidence.md) | **支持，限官方摘要。** 摘要明确给出比较、区间及解决率边界。图 2.2 是登录案例示意。与全生命周期成本的关系仍需其他数据。[ACL 摘要](https://aclanthology.org/2026.emnlp-main.738/) |
| V22 · 实证发现 | Zhang 的幻觉解释、Jain 的 41.80%→86.82% 和独立子集 84.39%→67.32%、Eghbali 的预测及修正。§2.3.1 第 21 行、§2.3.2 第 3–5 行和表 2.3。[§2.3.1](../chapters/ch02-literature-review/2.3.1-context-continuity-and-risks-to-agent-assisted-code.md) · [§2.3.2](../chapters/ch02-literature-review/2.3.2-existing-approaches-and-empirical-evidence.md) | **待核。** 分开核模型、正确调用的定义、oracle 与低精度子集。保留因果表述的条件。[质量文献图](../references/ch02/2.3-software-quality/reference-map.md) |
| V23 · 实证发现 | Hai 在 RepoExec 测得完整依赖上下文最好，Le-Anh 对外部库检索在基准中报告功能正确性提高。§2.3.2 第 5、18 行。[§2.3.2](../chapters/ch02-literature-review/2.3.2-existing-approaches-and-empirical-evidence.md) | **支持，限官方摘要和各自设置。** 两个官方摘要均支持其方向。正文参考文献中的 Le-Anh 链接错误，见 CE-001。[Hai](https://aclanthology.org/2025.findings-naacl.82/) · [Le-Anh](https://aclanthology.org/2026.findings-emnlp.433/) |
| V24 · 实证数字 | Shen 的 Pass@1 +4.7 个百分点，Liu 2025 的 57.6%，CompactionBench 的 77.95%/73.04%。§2.3.2 第 7–9 行和表 2.3。[§2.3.2](../chapters/ch02-literature-review/2.3.2-existing-approaches-and-empirical-evidence.md) | **待核。** 核任务集、模型平均值、对照、阈值和指标。不得将两个 compaction 试验合并为同一处理。[质量文献图](../references/ch02/2.3-software-quality/reference-map.md) |
| V25 · 实证发现与质量指标理由 | Duan 的 Jira 缺陷和回归通过率，Egashira 的脚本检出能力。§2.3.3 第 5–7 行。[§2.3.3](../chapters/ch02-literature-review/2.3.3-research-gap-and-evaluation-rationale.md) | **待核。** 核原始缺陷定义、基准通过与 mutant 检出率的含义。与本研究生成 E2E 脚本的关系仅是测量动机。[质量文献图](../references/ch02/2.3-software-quality/reference-map.md) |
| V26 · 公式与示意 | 全保留且每次新增历史固定时，第 i 次输入为 B+(i−1)d，累计 nB+dn(n−1)/2。§2.4.1 第 7–13 行、图 2.3。[§2.4.1](../chapters/ch02-literature-review/2.4.1-sources-of-token-consumption-in-agent-assisted-development.md) · [SVG](../chapters/ch02-literature-review/figures/2.4-token-accumulation.svg) | **支持。** 等差数列及图中 n=3 的 3B+3d 核算一致。已标为假设示意。Fan 实际轨迹的幅度见 V27。 |
| V27 · 实证发现 | SWE-Effi 的重复历史、失败运行开销、CPU 时间和效果分数，Bai 的 30 倍用量及难度相关性。§2.4.1 第 15–21 行、表 2.4、§2.4.2 第 19、38 行。[§2.4.1](../chapters/ch02-literature-review/2.4.1-sources-of-token-consumption-in-agent-assisted-development.md) · [§2.4.2](../chapters/ch02-literature-review/2.4.2-existing-approaches-and-empirical-evidence.md) | **待核。** 按 SWE-Effi v1 Tables 1–3、§5 查指标、单位及对照。核 Bai 样本及关于用量与难度的分析范围。[计算成本图](../references/ch02/2.4-computational-cost/reference-map.md) |
| V28 · 实证数字 | Lindenbauer 的成本与 solve rate，Yang 在 1/10 缓存定价下的调用减少和成本增加。§2.4.1 第 33 行，§2.4.2 第 5–7、29、34 行。[§2.4.1](../chapters/ch02-literature-review/2.4.1-sources-of-token-consumption-in-agent-assisted-development.md) · [§2.4.2](../chapters/ch02-literature-review/2.4.2-existing-approaches-and-empirical-evidence.md) | **待核。** 按 Lindenbauer v1 Table 1 核 53.4% 与摘要差异、成本显著性，按 Yang 原文核价格场景及 18–34% 与 33–42% 区间。[计算成本图](../references/ch02/2.4-computational-cost/reference-map.md) |
| V29 · 实证数字 | Fan 2026 的 176 个设置、30B/550B 的 planning 比较与费用，Gao 和 Peng 在 100 个任务上的固定与动态预算结果。§2.2.2 第 7 行、§2.4.1 第 21 行和表 2.4、§2.4.2 第 13、17、32–33 行。[§2.2.2](../chapters/ch02-literature-review/2.2.2-existing-approaches-and-empirical-evidence.md) · [§2.4.2](../chapters/ch02-literature-review/2.4.2-existing-approaches-and-empirical-evidence.md) | **待核。** 按 Fan v1 §3.2 Table 3 核匹配设置、精度差异和成本。按 Gao/Peng 原文核 24–68% 与 12–24% 的分母及对照。[计算成本图](../references/ch02/2.4-computational-cost/reference-map.md) |
| V30 · 研究事实 | 工业系统约 722,000 LOC、近 70 个库、团队 13 人，两位开发者经验与工具、12 周执行、非随机分配。§1.5.1、§1.6、§4.1.1–4.1.4。[§1.5.1](../chapters/ch01-introduction/1.5.1-technical-and-architectural-scope.md) · [§4.1.1](../chapters/ch03-research-methodology/3.1.1-quasi-experimental-design.md) · [§4.1.2](../chapters/ch03-research-methodology/3.1.2-task-selection-classification-and-developer-assignment.md) · [§4.1.4](../chapters/ch03-research-methodology/3.1.4-experimental-procedure.md) | **待核。** 正文说明了环境和设计。版本、数量、实际执行与纳入样本依赖获授权的配置和研究记录。见 CE-005。 |
| V31 · 方法定义与文献理由 | 三类复杂度按估计工作日划分，Wood/Jørgensen 提供动机。§4.1.2 第 5–15 行及表 4.1。[§4.1.2](../chapters/ch03-research-methodology/3.1.2-task-selection-classification-and-developer-assignment.md) | **部分支持。** 正文明确阈值由本研究设定，内部边界连贯。原始文献理论和实际分类记录待核。 |
| V32 · 方法定义与数据 | Lead time、缺陷密度、E2E 分母、脚本修正次数、changed LOC、tokens 和 USD、缺失与比率处理。§4.2–4.2.5，§4.3.2。[§4.2.1](../chapters/ch03-research-methodology/3.2.1-delivery-efficiency-metrics.md) · [§4.2.2](../chapters/ch03-research-methodology/3.2.2-code-quality-metrics.md) · [§4.2.3](../chapters/ch03-research-methodology/3.2.3-computational-resource-cost-metrics.md) · [§4.2.4](../chapters/ch03-research-methodology/3.2.4-data-logging-sources.md) · [§4.2.5](../chapters/ch03-research-methodology/3.2.5-data-preparation-and-analysis.md) | **部分支持。** 公式、分母、数据源和用途可以在正文互核。原始记录、Xu/Pan/Mockus 原文和最终数据尚待查。摘要与方法不一致处见 AL-003 至 AL-005。 |
| V33 · 解释与效度 | 测试脚本有效性、缺陷随访长度、非随机分配、学习及样本限制。§4.3.1–4.3.4。[§4.3](../chapters/ch03-research-methodology/3.3-threats-to-validity.md) · [§4.3.1](../chapters/ch03-research-methodology/3.3.1-internal-validity.md) · [§4.3.2](../chapters/ch03-research-methodology/3.3.2-construct-validity.md) · [§4.3.3](../chapters/ch03-research-methodology/3.3.3-external-validity.md) · [§4.3.4](../chapters/ch03-research-methodology/3.3.4-conclusion-validity.md) | **部分支持。** 文稿设计支持所述归因与外推限制。Runeson 与 Höst 的引文、实际偏差规模和执行情况待核。E2E 的强解读见 CE-004。 |
| V34 · 示例与预期 | 邮件及登录例、图 2.1 和 2.2、研究目的和预期、正负效果均可能的机制推论。[§2.1.2](../chapters/ch02-literature-review/2.1.2-prompt-engineering.md) · [§2.1.3](../chapters/ch02-literature-review/2.1.3-context-engineering.md) · [§2.3.1](../chapters/ch02-literature-review/2.3.1-context-continuity-and-risks-to-agent-assisted-code.md) · [研究目标](../chapters/ch01-introduction/1.3-research-objectives.md) | **无需实证数值。** 这些用途是例示、研究问题或方案。借用的机制来源及图注归属仍按相应行核验。 |

## 证据覆盖与后续复核

- 上表登记 34 组主张。8 组在所列范围内有支持，8 组部分支持，16 组待核，1 组必要来源缺失，1 组属于示例或研究计划。部分支持或待核的行列出了仍需查原文的具体主张。错误引文链接、缺失条目和表述强度等发现另见 CE-001–008。
- 外部全文核验优先处理 §2.1 的分类与数字、§2.2.1–2.2.2 的任务量与时间比较、§2.3.1–2.3.3 的技术实验，以及 §2.4.1–2.4.2 的基准和费用数据。ACL 摘要来自 ACL 官方资料库中的对应论文条目。作者仓库的内容按项目文档使用。正文复核应记录论文版本、页码、表号及指标分母。[ACL Anthology 官方元数据](https://github.com/acl-org/acl-anthology/tree/master/data/xml) · [交付效率证据图](../references/ch02/2.2-delivery-efficiency/evidence-map.md) · [质量文献图](../references/ch02/2.3-software-quality/reference-map.md) · [计算成本图](../references/ch02/2.4-computational-cost/reference-map.md)
- 待研究记录可查时，优先核验实际样本、sandbox 边界、任务分配、E2E 记录与 gateway 取数口径。本次现行稿止于方法章，结果、讨论和结论待写。
