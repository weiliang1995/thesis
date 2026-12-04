# Phase 1 — Introduction

Status: Structure aligned; evidence, format and cross-chapter verification pending

## Purpose

Align the title and each section of Chapter 1 with the agreed [research foundation](00-research-foundation.md) before rewriting the manuscript.

## Confirmed decisions

- Apply British English consistently, including -ise/-isation spellings, following the [thesis-wide language standard](README.md#thesis-wide-language-standard).

- The study focuses on context management and memory retention in an agent harness, not agent harness engineering as a whole.
- Use production frontend development as the research scope.
- Code quality is evaluated using E2E test pass rate and defect density.
- Use direct and consistent terminology. Agent harness engineering may be discussed as a broader field, but must not label the study.
- Prioritise the main research argument over secondary background.
- Apply the [thesis-wide figure and table requirements](README.md#thesis-wide-figure-and-table-requirements). Identify and include useful figures and tables in each subsection, with supporting explanatory prose.

## Review sequence (proposed)

1. Research title
2. Research background
3. Problem statement
4. Research objectives
5. Research questions
6. Research scope and limitations
7. Other introduction sections and cross-section alignment

The exact section numbering will be reconciled with the existing manuscript before reviewing individual sections.

## 1.0 Research Title

### Confirmed direction — 3 December 2026

**Effects of Context Management and Memory Retention in an Agent Harness on Code Quality: An Empirical Study in Production Frontend Development**

- Adopt option A, using singular agent harness rather than agent harnesses.
- State the focal mechanisms, code quality, empirical approach and production frontend development scope directly.
- Do not use agent harness engineering as the study label or imply a positive result.
- Effects refers to the combined treatment; interpretation must respect the quasi-experimental design and its attribution limits.

## 1.1 Research Background

### Agreed section order — 3 December 2026

| Section | Working title | Purpose |
| --- | --- | --- |
| 1.1.1 | Coding Agents in Production Frontend Development | Establish the application and development context. |
| 1.1.2 | Agent Harness | Introduce the harness as the external execution environment of a coding agent and briefly present the six-layer architecture. |
| 1.1.3 | Context Management and Memory Retention | Narrow the discussion from the overall harness to the two focal mechanisms, explain their roles and relevance to code quality, and lead into the problem statement. |

Introduce the overall harness before discussing the two mechanisms so that readers understand where they fit. Keep the architecture overview concise; other layers are background, not additional research objectives. Do not present the six-layer architecture as a universal or standardised model without a source or an explicit qualification. Verify the original layer names, their relationships to the focal mechanisms, and the source of the framework before drafting. Detailed architecture and actual treatment implementation belong in the appropriate later chapters.

The section order is agreed. Paragraph-level content, evidence and exact headings remain subject to discussion.

### 1.1.1 Coding Agents in Production Frontend Development

Agreed paragraph-level direction — 3 December 2026:

| Paragraph | Main content | Boundary |
| --- | --- | --- |
| P1 | Briefly introduce coding agent adoption, supported by relevant usage or frequency data where available. Move directly to frontend development stages and what coding agents can do at each stage. | Distinguish coding agent adoption from general AI tool adoption. Do not present the five-stage development workflow as a universal or exhaustive frontend SDLC. |
| P2 | Narrow from the general industry context to the team's actual use of coding agents in production frontend development, including the relevant development activities. | Keep the setting anonymised as appropriate. Use verified team facts only; do not invent adoption rates, benefits, or observed problems. Detailed participants and experimental procedures belong in later chapters. |
| P3 | Briefly explain the basic working mechanism of a coding agent: receiving instructions and context, reasoning about the task, using tools, observing results and continuing execution. | Keep the explanation at a conceptual level. Cite relevant sources; leave detailed agent mechanisms to Chapter 2. |
| P4 | Briefly introduce the agent harness as the external environment supporting agent execution and transition to Section 1.1.2. | No detailed harness architecture or extended historical discussion here. |

For P1, the frontend development stages can be explained through requirement understanding, technical document writing, implementation, testing and code review, consistent with the agreed study workflow, while acknowledging that other development processes may differ. Include a concise table mapping each development stage to coding agent applications; support the table with explanatory prose.

Evidence to obtain before drafting: relevant and dated adoption statistics with clearly defined populations and measures; sources supporting coding agent capabilities across development stages and the basic agent execution mechanism; verified descriptions of the team's use of coding agents. No numerical claims or literature references are confirmed by this planning record.

### 1.1.2 Agent Harness

Agreed paragraph-level direction — 3 December 2026:

| Paragraph | Main content | Boundary |
| --- | --- | --- |
| P1 | Define the agent harness as the external execution environment supporting a coding agent; briefly explain its relationship to the agent and LLM. | No extended evolution from prompt engineering to context engineering or agent harness engineering. |
| P2 | Present the six-layer architecture in a figure and explain each layer's role in one or two sentences. | Confirm layer names, source and status of the framework before drafting; do not imply that it is an established universal architecture. Leave implementation details and comparisons to later chapters. |
| P3 | Identify context management and memory retention as the two mechanisms studied and transition to Section 1.1.3. | Do not imply that the research evaluates the entire harness or assume that the two mechanisms improve code quality. |

Keep this subsection concise. The figure should locate the focal mechanisms within the overall harness; its accompanying text must explain the layers and their relationship to the research scope. The final figure and references are pending verification.

### 1.1.3 Context Management and Memory Retention

Agreed paragraph-level direction — 3 December 2026:

| Paragraph | Main content | Boundary |
| --- | --- | --- |
| P1 | Define context management; explain selection, organisation, loading and updating of information such as requirements, codebase, API documentation and coding standards. Explain how information needs can vary by development stage. | Use a concise coding example; support substantive claims with literature. |
| P2 | Define memory retention; explain preservation and recovery of information acquired during development, such as decisions, task progress and requirement clarifications, for subsequent use. | Leave detailed techniques such as RAG, vector databases, context compaction and persistence implementations to Chapter 2. |
| P3 | Explain the relationship between the two mechanisms: retained information may become an input to context management, and relevant information is supplied to the coding agent during execution. | Include a conceptual information-flow figure; do not present it as the actual treatment architecture or evidence of an effect. |
| P4 | Explain the potential relevance of the mechanisms to code quality, using concrete examples of incomplete context or unretained decisions and their possible consequences. Lead into the problem statement. | Support claims with evidence, avoid assuming causation or improvement, and leave formal problem justification and research gaps to later sections. |

### Planned figures and tables — Section 1.1

| Section | Type | Planned content | Purpose and evidence |
| --- | --- | --- | --- |
| 1.1.1 P1 | Table | Development stages and coding agent applications | Explain the scope of agent usage; substantiate capabilities with relevant sources. |
| 1.1.1 P1 | Chart, where suitable data exist | Coding agent adoption or usage frequency | Visualize verified survey data with population, date, and measure; do not conflate general AI adoption with coding agent adoption. |
| 1.1.1 P3 | Figure | Basic coding agent execution loop | Explain agent interaction with tools and feedback; cite or adapt an appropriate source. |
| 1.1.2 P2 | Figure | Six-layer agent harness architecture, highlighting focal mechanisms | Locate the study within the harness; verify layer definitions and source. |
| 1.1.3 P1–P2 | Table | Context management and memory retention: responsibilities, information and examples | Clarify the distinction without treating mechanisms as independent. |
| 1.1.3 P3 | Figure | Information flow between context management, coding agent and memory retention | Explain their relationship; identify as a conceptual illustration. |
| 1.1.3 P4 | Table | Potential context/memory issues and possible code quality consequences | Motivate the study without asserting unsupported causal relationships; substantiate examples. |

All visual items are planned, not yet drawn or populated with verified data. Retain explanatory prose and avoid unnecessary duplication between figures and tables. Formal numbering, captions and sources will be assigned during drafting.

## 1.2 Problem Statement

### Agreed section structure — 3 December 2026

| Section | Working title | Purpose |
| --- | --- | --- |
| 1.2.1 | Context Management Limitations | Establish the specific engineering problems in acquiring, selecting, organising and using context. |
| 1.2.2 | Memory Retention Limitations | Establish the specific engineering problems in preserving and recovering information. |
| 1.2.3 | Empirical Research Gap | Establish the need for empirical evaluation of the combined context management and memory retention treatment on code quality in production frontend development. |

The researcher raised the question of where to discuss native Claude Code context retrieval. Agreed placement: briefly identify the relevant native mechanism and concrete limitation in 1.2.1, and follow the same principle for memory in 1.2.2. Reserve detailed native mechanisms, literature comparisons and technical explanations for Chapter 2; reserve actual study configuration and version-specific treatment implementation for the experiment chapter. Section 1.2.3 should synthesize evidence and establish the research gap rather than repeat the technical mechanisms. Verify actual Claude Code behaviour and version/configuration before making claims. Do not equate the absence of evidence with evidence of a limitation, or claim native Claude Code has no context or memory capabilities.

### Agreed paragraph-level direction — 3 December 2026

| Section | P1 | P2 | P3 | P4 |
| --- | --- | --- | --- | --- |
| 1.2.1 | Specific context management problems | Brief native Claude Code retrieval/loading mechanism and relevant limitations | Concrete production frontend scenarios | Evidence and potential code quality implications |
| 1.2.2 | Specific memory retention problems | Brief native Claude Code memory mechanism and relevant limitations | Information continuity across development stages or sessions | Evidence and potential code quality implications |
| 1.2.3 | Representative existing approaches | Study settings and evaluation measures | Evidence-supported gap in production frontend development and code quality evaluation | Introduce the empirical comparison |

### 1.2.1 Context Management Limitations — agreed direction, 3 December 2026

Distinguish two problem dimensions: the availability of relevant information and the use of information already available. Discuss the latter as a problem evidenced in prior research or native agent behaviour, not as a measured variable or the objective of this study.

| Candidate problem | Potential limitation to investigate |
| --- | --- |
| Context retrieval | Relevant information is not retrieved. |
| Context selection | Required information is omitted or irrelevant information is included. |
| Context loading | Relevant information is not made available at the appropriate development stage. |
| Context organisation | Information is structured or positioned in ways that may hinder its use. |
| Use of available context (context utilisation in relevant literature) | The agent does not correctly apply information that is already available. |

For each candidate, establish the relevant native mechanism, specific limitation, concrete frontend scenario, supporting literature or verified observation, and relationship to the actual treatment. Keep only substantiated problems relevant to the research scope. Different development stages may require different context; illustrate with a stage-specific example. Do not attribute every incorrect output to context management, infer native Claude Code limitations from general LLM studies alone, or claim that this treatment directly measures or resolves context utilisation. The classification is agreed as a working direction; individual claims and their evidence are not yet confirmed.

### 1.2.2 Memory Retention Limitations — agreed direction, 3 December 2026

Focus on information continuity during development. Context management concerns the information made available during execution, while memory retention concerns preservation of information for subsequent use. Recovering retained information and loading it into the current context may involve both mechanisms. Distinguish actual information loss from failure to use information that remains available.

| Candidate problem | Potential limitation to investigate |
| --- | --- |
| Information loss | Previously acquired relevant information is lost or not retained. |
| Incomplete retention | Important details are omitted from retained information. |
| Information persistence | Relevant information does not persist across sessions when required. |
| Information recovery | Previously retained information is not recovered when needed. |
| Information consistency | Retained information becomes inconsistent with current requirements or decisions. |

Discuss three potentially overlapping scenarios within a task: long-running sessions (including context compaction where applicable), transitions between the five development stages, and continuation across sessions. Emphasize continuity across development stages, while establishing whether the actual treatment covers each scenario. Cross-task memory is not a primary discussion direction unless supported by the implementation; its final scope remains open.

Follow the agreed four-paragraph structure: state the concrete problems, briefly explain relevant native Claude Code capabilities and evidenced limitations, illustrate the development scenarios, and establish the potential relevance to code quality using literature. Verify the actual version/configuration and distinguish general LLM evidence from Claude Code-specific evidence. These categories are an agreed working framework, not established defects or confirmed treatment capabilities.

### 1.2.3 Empirical Research Gap — investigation reconciled; source verification pending

The narrative agreed in [Research Gap Investigation](research-gap-investigation.md) is incorporated here. Use the [reference index](research-gap-references.md) for candidate sources (R01–R20). Retain the four-paragraph structure and the confirmed research foundation.

**Central argument:** problem-driven, not technology-driven. The primary contribution is additional empirical evidence about code quality in production frontend development. Context management and memory retention are selected, practically implementable means to investigate this problem; the agent harness is their execution environment. Do not claim novelty of combining the mechanisms, superiority over competing approaches, or an evaluation of agent harness engineering as a whole.

| Paragraph | Confirmed content direction | Candidate evidence and boundaries |
| --- | --- | --- |
| P1 — Existing empirical findings | Acknowledge substantial prior research and present representative positive, null, negative or mixed findings. Establish why the benefits of context management and memory retention cannot be assumed. | R01/R03 and R04/R06/R07 are candidate contrasts. R08/R09/R10 show that combined or overlapping approaches already exist. Different interventions, baselines, tasks and outcomes prevent direct comparison of effect sizes or claims of strict contradiction. |
| P2 — Practical applicability | Compare selected approaches against the actual engineering requirements: external intervention without modifying the underlying LLM, ongoing production frontend work, the common development workflow, and relevant code quality outcomes. Consider technical feasibility, study setting, sample and measurement. | R08/R09/R10/R11 for mechanisms and practical precedents; R12–R15 for frontend, web and real development settings; R13/R16–R20 for functional and defect-related measurements. Acknowledge precedents; do not dismiss other approaches or claim that our metrics are novel or universally superior. Use a selective table, not an exhaustive review. |
| P3 — Domain-specific motivation and empirical need | Describe the actual production trading frontend: precise order parameters, product-specific rules, real-time state and risk-related information. Explain how frontend defects may affect user-facing behaviour and, in some circumstances, have financial consequences. Connect these requirements to the need for context-specific empirical code quality evidence. | Examples such as incorrect order input, misleading margin or position displays and stale market information are illustrative, not verified incidents. Support domain claims with credible sources or verified anonymised system facts. Do not claim financial loss or trading safety is measured, or that no comparable study exists. |
| P4 — Research direction | Introduce the empirical comparison of the native agent harness and the agent harness with the combined context management and memory retention treatment. Evaluate code quality using E2E test pass rate and defect density under the shared five-stage development workflow. Transition to research objectives. | No prediction of improvement or attribution of independent effects to either mechanism. Final interpretation must match the quasi-experimental design, comparable conditions and actual measures. |

**Research gap to substantiate during drafting:** existing findings across different approaches, settings and evaluation conditions do not automatically establish the practical effects of the selected joint treatment in the present development environment. The study seeks context-specific empirical evidence, not a claim of absence of prior research. The targeted investigation is not a systematic review and does not establish research scarcity or universal disagreement.

**Planned visuals:** include a selective table comparing representative studies with present application requirements (mechanisms, implementation constraints, setting/sample, measures, applicability). Use a concise conceptual figure linking production trading frontend characteristics to code quality concerns, the selected intervention and empirical evaluation, if it adds clarity. Accompany both with explanatory prose and cite verified sources. Reserve comprehensive literature synthesis for Chapter 2.

**Handoff and verification:** The investigation and narrative alignment are complete for structural planning. Exact paper metadata, full-text methods, numerical findings, domain-risk evidence and manuscript wording remain pending. In particular, verify R18/R19 measurement definitions and distinguish E2E case pass rate from task resolution and defects per changed KLOC from differently normalised defect measures. R03/R06/R07/R11/R14 may also support 1.2.1/1.2.2 after verification; do not infer native Claude Code-specific limitations from general LLM evidence alone. The reference index is a candidate reading list, not a final bibliography. No change to the title, research variables, study scope or other confirmed decisions is required by this handoff.

### Planned figures and tables

- 1.2.1: conceptual information acquisition and use diagram, distinguishing retrieval/selection/loading from utilisation. Do not represent it as a verified Claude Code internal pipeline.
- 1.2.2: figure showing information continuity within/across sessions and development stages; table mapping substantiated memory retention limitations to potential code quality implications. Verify the scenarios and avoid duplicating Section 1.1.3.
- 1.2.3: selective representative-study versus application-requirements table covering mechanisms, feasibility, study setting/sample and quality measures; conceptual research-motivation figure if useful. Reserve comprehensive literature synthesis for Chapter 2.

### Terminology decision — 3 December 2026

Retain context management as the focal research term and keep the title and independent variable unchanged. The researcher clarified that the intervention constructs the external execution environment in which the coding agent operates, rather than modifying the underlying LLM. Context management concerns how information is selected, organised and made available; context utilisation concerns how the agent uses the available information. Context utilisation may be influenced by external context design without modifying model internals, and terminology overlaps in the literature. Avoid framing the present study, title, objectives, questions, treatment or measurements in terms of context utilisation, because this could suggest that the study measures utilisation. The term is not banned: use it accurately when citing prior studies and explaining evidence of limitations in how native coding agents use available context. Distinguish missing or poorly managed information from failure to use information already available. In interpreting results, discuss utilisation only when necessary as a literature-supported possible explanation, not as a demonstrated mechanism or measured outcome. Code quality outcomes alone cannot establish improved utilisation or attribute a failure to it without direct evidence of information availability and use. Verify specific treatment operations against the actual implementation.

Candidate readings for Chapter 2 (not yet a full literature review):
- Anthropic, Effective context engineering for AI agents (https://www.anthropic.com/research/effective-context-engineering-for-ai-agents).
- Liu et al., Lost in the Middle: How Language Models Use Long Contexts (https://arxiv.org/abs/2307.03172).
- Wang et al., Towards an Understanding of Context Utilization in Code Intelligence (https://arxiv.org/abs/2504.08734).
- Liu et al., Context as a Tool: Context Management for Long-Horizon SWE-Agents (https://arxiv.org/abs/2512.22087).

Specific problem claims, actual native behaviour and supporting evidence still require review.

## 1.3 Research Objectives — comparison-oriented wording agreed (working decision)

Adopt option A: two empirical objectives, one for E2E test pass rate and one for defect density. Implementation of the treatment is an experimental means, not a separate research objective. Task complexity remains a stratified analysis dimension rather than an additional objective.

The researcher raised a methodological wording question about "evaluate the effect". Effect-oriented wording does not presuppose a positive result and is not inherently incompatible with quasi-experimental design; however, causal attribution depends on the actual assignment procedure, comparability, confounding and analysis. Do not claim that the design establishes causality merely because it is called quasi-experimental. Candidate methodology reference: [Quasi-Experimental Designs for Causal Inference](https://pmc.ncbi.nlm.nih.gov/articles/PMC6086368/).

Agreed working wording — 3 December 2026:

- RO1: To compare the E2E test pass rate between the native and treatment agent harnesses in production frontend development.
- RO2: To compare the defect density between the native and treatment agent harnesses in production frontend development.

Define the treatment agent harness as the environment with the combined context management and memory retention intervention. Neither objective estimates independent mechanism effects. Use comparison-oriented wording for the corresponding research questions. The researcher chose "compare" for now. The precise assessor feedback is unverified; the concern about causal attribution and presupposing an effect is recorded separately in [01 — Cause and Effect](../questions/01-cause-and-effect.md). Revisit the final RO/RQ wording and the confirmed title's use of "Effects" after checking the actual design in Chapter 3 and clarifying the feedback; do not change the title at this stage.

Planned alignment table: objective, research question, treatment comparison, outcome measure and analysis dimension. Finalize jointly with Section 1.4 to avoid duplication.

## 1.4 Research Questions — comparison-oriented wording agreed (working decision)

Agreed working wording — 3 December 2026:

- RQ1: How does the E2E test pass rate compare between the native and treatment agent harnesses in production frontend development?
- RQ2: How does defect density compare between the native and treatment agent harnesses in production frontend development?

Maintain a one-to-one correspondence between objectives and questions. Use direct, natural wording; "compare" is neutral and does not presuppose a difference or establish causation. Do not add separate questions about implementation, context utilisation, individual mechanism effects or task complexity. Task complexity remains a stratified analysis dimension.

| Objective | Research question | Outcome measure | Analysis dimension |
| --- | --- | --- | --- |
| RO1 | RQ1 | E2E test pass rate | Task complexity |
| RO2 | RQ2 | Defect density (defects per KLOC of changed code) | Task complexity |

Both rows compare the native agent harness with the treatment agent harness implementing the combined context management and memory retention intervention. The table is an alignment aid; include a concise manuscript alignment table where appropriate, with explanatory prose, without duplicating the complete RO/RQ text unnecessarily. Operational definitions and analytical procedures remain subject to Chapter 3 review.

Retain the current title and research foundation. The causal wording question remains open in [01 — Cause and Effect](../questions/01-cause-and-effect.md); reconcile the title, objectives and questions after reviewing the actual design and clarifying the assessor feedback.

## Research Scope — agreed direction, 3 December 2026

Section numbering will be reconciled with the existing manuscript. Apply the supervisor's boundary-setting approach: ask whether the actual study design and evidence can directly support conclusions for each object, setting or outcome. If uncertain, treat the extension as outside the scope until supported. The Yes/No exercise is an internal planning and review technique, not the manuscript presentation format. Outside scope does not mean that findings cannot inform future studies; it means direct applicability has not been established.

### Internal boundary checklist (not a manuscript table)

| Boundary question | Decision |
| --- | --- |
| Is the study limited to Claude Code CLI and the underlying LLM configuration actually used? | Yes |
| Can results directly establish effects or differences for Codex, Gemini CLI, other coding agents or other LLMs? | No |
| Does the study modify model architecture, training or fine-tuning? | No |
| Does the study compare the native and treatment agent harnesses, with the combined context management and memory retention intervention? | Yes |
| Can the study establish effects of either mechanism independently, evaluate the entire harness, or compare unrelated harness implementations? | No |
| Does the study directly measure context utilisation? | No |
| Does the study concern frontend development for the actual production trading system, selected developers and tasks? | Yes |
| Can results directly establish applicability to other products, teams, technology stacks, non-trading frontend systems, backend, mobile or full-stack development? | No |
| Does the study cover the five agreed development stages? | Yes |
| Does the study cover the entire SDLC, compare different workflows, or estimate independent effects of development stages? | No |
| Does the study evaluate selected aspects of code quality through E2E test pass rate and defect density? | Yes |
| Does it measure delivery efficiency, token consumption, all code quality attributes, financial loss or trading safety? | No |
| Is task complexity a stratified analysis dimension rather than a separate intervention? | Yes |

Actual participant sample, study period, technology stack, task eligibility, model configuration and treatment operations must be confirmed during the methodology and experiment reviews. Do not introduce unverified factual restrictions (such as excluding greenfield tasks) before inspecting the actual study.

### Agreed manuscript content plan

| Paragraph | Focus | Required boundary |
| --- | --- | --- |
| P1 | Development environment | Define the production trading frontend, actual technology stack, participating team/developers, study period and eligible development tasks. Do not generalise directly to other products, teams or domains. |
| P2 | Coding agent | Limit the study to Claude Code CLI and the model configuration used; exclude other coding agents and models, and changes to model internals. |
| P3 | Agent harness | Define the native and treatment conditions and the joint context management and memory retention intervention; exclude independent component effects, entire-harness evaluation, other harness comparisons and direct context utilisation measurement. |
| P4 | Development workflow | Limit the study to requirement understanding, technical document writing, implementation, testing and code review. Do not imply coverage of the full SDLC or comparison of workflows. |
| P5 | Code quality measurement | Limit evaluation to E2E test pass rate and defect density (per changed KLOC). Exclude other unmeasured quality attributes, delivery efficiency, token consumption and financial outcomes. |

Write the confirmed scope as clear academic prose, not a Yes/No questionnaire. State exclusions in concise categories rather than listing every alternative product or technique. The researcher explicitly decided that a scope diagram is unnecessary: the prose can communicate these boundaries clearly without redundant visuals. The internal checklist and paragraph planning table are planning aids, not mandatory manuscript tables. This is consistent with the thesis-wide requirement to use figures and tables where they materially improve understanding.

Distinguish deliberate scope boundaries from constraints on interpretation; reserve detailed threats to validity and mitigation for Chapter 3.

## Research Limitations — agreed direction, 3 December 2026

Keep this section focused on four primary limitations, one paragraph each.

| Paragraph | Limitation | Content direction |
| --- | --- | --- |
| P1 | Experimental control | The active production development environment limits the extent to which experimental conditions and external factors can be controlled. Explain actual constraints without claiming that no controls are possible. |
| P2 | Task comparability | Development tasks may differ in complexity, business logic, code dependencies and requirement clarity. Classification by complexity improves comparability but does not establish equivalence. |
| P3 | Agent non-determinism | Coding agent behaviour and outputs may vary even with similar model configuration, instructions and context. Avoid unsupported claims about the extent or direction of this variation. |
| P4 | Developer variability | Developers may differ in technical experience, domain knowledge, codebase familiarity, agent familiarity, development practices and human intervention. These differences may influence code quality and the comparison between conditions. |

The researcher explicitly chose not to include treatment attribution, measurement coverage or generalisability as additional limitations or a closing summary in this section. Their boundaries are already established in Research Scope; retain their implications for validity and interpretation in the relevant methodology and discussion sections. This omission from Chapter 1 is not a claim that the underlying limitations are absent.

Use concise academic prose; no additional figure or table is needed because the four limitations are readily explained in text. Reserve detailed threats, mitigation strategies and remaining risks for Chapter 3. Verify actual study procedures before stating which controls or mitigation measures were applied.

## Research Significance and Research Contribution — proposed omission as standalone sections

The researcher prefers not to include standalone Research Significance or Research Contribution sections in Chapter 1. Their essential functions are already addressed in Section 1.2.3 (domain-specific motivation, practical applicability, empirical need and intended empirical contribution) and Section 1.3 (research objectives). Avoid duplicating these arguments. Summarise the actual contributions in the conclusion based on the study results, rather than claiming an achieved contribution in the introduction.

This is a structural preference, subject to checking the applicable programme/thesis format and the existing manuscript structure. If a dedicated section is mandatory, retain only the minimum necessary content and avoid duplication. No change to the research foundation, title or manuscript is implied.

## Thesis Organisation — agreed omission as a standalone section

The researcher decided not to include a standalone Thesis Organisation section. The conventional chapter structure and table of contents provide sufficient orientation. Verify whether the applicable MSE coursework dissertation format mandates this or either of the previously omitted sections; if required, add only the necessary concise material.

## Agreed Chapter 1 structure

| Section | Title |
| --- | --- |
| 1.1 | Research Background |
| 1.1.1 | Coding Agents in Production Frontend Development |
| 1.1.2 | Agent Harness |
| 1.1.3 | Context Management and Memory Retention |
| 1.2 | Problem Statement |
| 1.2.1 | Context Management Limitations |
| 1.2.2 | Memory Retention Limitations |
| 1.2.3 | Empirical Research Gap |
| 1.3 | Research Objectives |
| 1.4 | Research Questions |
| 1.5 | Research Scope and Limitations |
| 1.5.1 | Research Scope |
| 1.5.2 | Research Limitations |

The structural plan is aligned, with numbering subject to format verification. Proceed to Chapter 2 planning; revisit Chapter 1 during cross-chapter review. Do not rewrite the manuscript yet.

## Section-level requirements

Section 1.1 paragraph-level direction is aligned. Section 1.2 subsection and paragraph-level structure is aligned. The separate research gap investigation has been reconciled into 1.2.3; specific source claims, domain evidence and final manuscript wording remain pending verification. Sections 1.3 and 1.4 are aligned with comparison-oriented objectives and questions as a working decision. The cause-and-effect wording question remains open. Research Scope and Research Limitations are aligned. Standalone significance, contribution and thesis organisation sections are omitted by agreement, subject to programme format requirements. Cross-section alignment, final causal wording and evidence verification remain open.

## Cross-chapter writing boundary — confirmed, 4 December 2026

Chapter 1 should present the research background, motivation, problem, purpose, objectives and scope in an accessible and concise manner. Necessary overlap with Chapter 2 is intentional: introductory definitions, the harness architecture, the two information management mechanisms, their possible code quality consequences and the research gap may be introduced here before deeper technical and empirical treatment in Chapter 2. Do not remove useful introductory content merely because the same topic appears later. Maintain consistent definitions and claims; use a level of explanation and figures/tables appropriate to each chapter, with cross-references where helpful. Reserve detailed empirical comparisons, technical mechanisms and evidence synthesis for Chapter 2. This is a division of explanatory responsibility, not a prohibition on overlap. The structural plan is unchanged.

## Changes required

Implement the agreed structure during the later manuscript rewriting phase; apply British English consistently.

## Evidence required

Pending section-by-section review.

## Open questions

- Verify applicable MSE dissertation format requirements and section numbering.
- Resolve the cause-and-effect wording question after reviewing the actual research design.
- Verify source claims, trading-domain evidence and experimental details before drafting.
