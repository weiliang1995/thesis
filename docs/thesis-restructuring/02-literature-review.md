# Phase 2 — Literature Review

Status: In discussion

## Purpose

Align Chapter 2 with the [research foundation](00-research-foundation.md), [Chapter 1 plan](01-introduction.md), and [research gap investigation](research-gap-investigation.md). Review the literature chapter subsection by subsection before rewriting. Use British English and follow the [thesis-wide writing requirements](README.md).

## Confirmed decisions

- Lead with the concepts most directly relevant to the research. Avoid a lengthy progression from LLM fundamentals through prompt engineering and context engineering before introducing the agent harness.
- Adopt a top-down structure for Section 2.1: explain the agent harness first, then discuss prompt and context engineering in relation to it, and finally explain the relevant coding agent execution mechanisms.
- Keep the technical foundation proportionate to the focal research mechanisms. Do not frame the study as an evaluation of agent harness engineering as a whole.
- Preserve useful existing literature and evidence; revise or remove material no longer relevant to the narrowed scope. Do not modify the manuscript during planning.

## 2.1 Agent Harness Engineering — subsection structure agreed, 3 December 2026

| Section | Working title | Purpose |
| --- | --- | --- |
| 2.1.1 | Agent Harness | Introduce the harness directly, its role, architecture and representative engineering practices; locate context management and memory retention within it. |
| 2.1.2 | Prompt and Context Engineering | Explain the roles of instructions and information within the harness, why the existence of a harness alone does not ensure suitable task instructions or context, and the relationships among these engineering concerns. |
| 2.1.3 | Coding Agent Execution Model | Explain the relevant model and agent execution mechanisms behind these concerns and transition to the two focal mechanisms. |

Avoid presenting these engineering approaches as mutually exclusive or as a hierarchy of guaranteed improvements. Do not repeat Chapter 1's introductory definitions at length. Replace the extended email example with concise development examples where useful. Detailed paragraph plans and visuals remain subject to subsection review.

### 2.1.1 Agent Harness — paragraph and visual plan agreed, 3 December 2026

| Paragraph | Focus | Content direction |
| --- | --- | --- |
| P1 | Definition and role | Open directly with the agent harness and its relationship to the LLM and coding agent. Explain that Claude Code already provides a native harness and that its execution environment can be configured or extended. Introduce the conceptual relationship figure. |
| P2–P3 | Existing engineering practices | Synthesise the representative accounts of Mitchell Hashimoto, Anthropic, OpenAI and LangChain, comparing design concerns, mechanisms, reported evidence and limitations. Distinguish engineering reports from peer-reviewed research and verify claims against original sources. |
| P4–P5 | Harness architecture | Present the six-layer framework used in the existing Trade-Harness design: Information Boundary; Tool System; Execution Orchestration; Memory and State; Evaluation and Observability; Constraints, Validation and Recovery. Briefly explain each layer, with greater emphasis on Information Boundary and Memory and State and their relationship to context management and memory retention. These mechanisms may span layers. |
| P6 | Remaining engineering challenges | Explain why the presence of a harness does not ensure that instructions are appropriate, relevant information is available or information is retained. Transition to prompt and context engineering without implying that the engineering approaches are mutually exclusive. |

Keep this subsection concise and literature-led. The six-layer framework is the project's conceptual design, not a universally accepted taxonomy; verify its provenance and clearly label its status. Do not present the actual treatment implementation here; reserve implementation details for the experiment chapter. Neither the architecture nor the reported practices establish that the treatment improves code quality.

#### Required figures and table

| Placement | Type | Content and purpose |
| --- | --- | --- |
| P1 | Figure | **Relationship between an LLM, an agent harness and a coding agent.** Show the LLM and external harness as components of the agent (conceptually, Agent = LLM + Harness), distinguishing model inference from the surrounding execution environment. Treat this as a simplified architectural illustration, not a universal formal definition. Cite or adapt an appropriate verified source. |
| P2–P3 | Table | **Representative agent harness engineering practices.** Compare source, engineering focus, mechanisms, reported evidence and limitations. Populate with verified original-source evidence. |
| P4–P5 | Figure | **Six-layer agent harness architecture.** Display all six named layers and highlight the primary relationships of context management to Information Boundary and memory retention to Memory and State. Avoid implying an exclusive one-to-one mapping or a sequential execution pipeline. Identify the framework's provenance and retain concise explanatory prose. |

Both figures are required and serve different purposes: the first explains the system boundary; the second explains the harness's internal functional responsibilities. Use a consistent conceptual representation with Chapter 1 and avoid duplicating lengthy explanations. Figure numbering, source attribution and final drawings are pending the writing phase.

## Remaining chapter structure — provisional

Review each section sequentially. Context management, memory retention, code quality evaluation and literature synthesis are candidate subsequent sections; exact structure and subsection titles are not yet agreed. Delivery efficiency and token consumption are no longer primary research outcomes.

## Evidence required

Use existing Chapter 2 sources and the [candidate reference index](research-gap-references.md). Verify original publications, versions, claims, metrics and applicability before drafting. Distinguish engineering reports from peer-reviewed empirical studies.

## Open questions

- Confirm the paragraph-level structure and visual plan for 2.1.2 and 2.1.3.
- Confirm the remaining subsections and their content boundaries sequentially.
