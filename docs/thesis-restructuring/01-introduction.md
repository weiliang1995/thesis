# Phase 1 — Introduction

Status: In discussion

## Purpose

Align the title and each section of Chapter 1 with the agreed [research foundation](00-research-foundation.md) before rewriting the manuscript.

## Confirmed decisions

- The study focuses on context management and memory retention in an agent harness, not agent harness engineering as a whole.
- Use production frontend development as the research scope.
- Code quality is evaluated using E2E test pass rate and defect density.
- Use direct and consistent terminology. Agent harness engineering may be discussed as a broader field, but must not label the study.
- Prioritize the main research argument over secondary background.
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

Introduce the overall harness before discussing the two mechanisms so that readers understand where they fit. Keep the architecture overview concise; other layers are background, not additional research objectives. Do not present the six-layer architecture as a universal or standardized model without a source or an explicit qualification. Verify the original layer names, their relationships to the focal mechanisms, and the source of the framework before drafting. Detailed architecture and actual treatment implementation belong in the appropriate later chapters.

The section order is agreed. Paragraph-level content, evidence and exact headings remain subject to discussion.

### 1.1.1 Coding Agents in Production Frontend Development

Agreed paragraph-level direction — 3 December 2026:

| Paragraph | Main content | Boundary |
| --- | --- | --- |
| P1 | Briefly introduce coding agent adoption, supported by relevant usage or frequency data where available. Move directly to frontend development stages and what coding agents can do at each stage. | Distinguish coding agent adoption from general AI tool adoption. Do not present the five-stage development workflow as a universal or exhaustive frontend SDLC. |
| P2 | Narrow from the general industry context to the team's actual use of coding agents in production frontend development, including the relevant development activities. | Keep the setting anonymized as appropriate. Use verified team facts only; do not invent adoption rates, benefits, or observed problems. Detailed participants and experimental procedures belong in later chapters. |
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
| P1 | Define context management; explain selection, organization, loading and updating of information such as requirements, codebase, API documentation and coding standards. Explain how information needs can vary by development stage. | Use a concise coding example; support substantive claims with literature. |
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
| 1.2.1 | Context Management Limitations | Establish the specific engineering problems in acquiring, selecting, organizing and using context. |
| 1.2.2 | Memory Retention Limitations | Establish the specific engineering problems in preserving and recovering information. |
| 1.2.3 | Empirical Research Gap | Establish the need for empirical evaluation of the combined context management and memory retention treatment on code quality in production frontend development. |

The researcher raised the question of where to discuss native Claude Code context retrieval. Agreed placement: briefly identify the relevant native mechanism and concrete limitation in 1.2.1, and follow the same principle for memory in 1.2.2. Reserve detailed native mechanisms, literature comparisons and technical explanations for Chapter 2; reserve actual study configuration and version-specific treatment implementation for the experiment chapter. Section 1.2.3 should synthesize evidence and establish the research gap rather than repeat the technical mechanisms. Verify actual Claude Code behavior and version/configuration before making claims. Do not equate the absence of evidence with evidence of a limitation, or claim native Claude Code has no context or memory capabilities.

### Agreed paragraph-level direction — 3 December 2026

| Section | P1 | P2 | P3 | P4 |
| --- | --- | --- | --- | --- |
| 1.2.1 | Specific context management problems | Brief native Claude Code retrieval/loading mechanism and relevant limitations | Concrete production frontend scenarios | Evidence and potential code quality implications |
| 1.2.2 | Specific memory retention problems | Brief native Claude Code memory mechanism and relevant limitations | Information continuity across development stages or sessions | Evidence and potential code quality implications |
| 1.2.3 | Representative existing approaches | Study settings and evaluation measures | Evidence-supported gap in production frontend development and code quality evaluation | Introduce the empirical comparison |

### 1.2.1 Context Management Limitations — agreed direction, 3 December 2026

Distinguish two problem dimensions: the availability of relevant information and the use of information already available. Discuss the latter as a problem evidenced in prior research or native agent behavior, not as a measured variable or the objective of this study.

| Candidate problem | Potential limitation to investigate |
| --- | --- |
| Context retrieval | Relevant information is not retrieved. |
| Context selection | Required information is omitted or irrelevant information is included. |
| Context loading | Relevant information is not made available at the appropriate development stage. |
| Context organization | Information is structured or positioned in ways that may hinder its use. |
| Use of available context (context utilization in relevant literature) | The agent does not correctly apply information that is already available. |

For each candidate, establish the relevant native mechanism, specific limitation, concrete frontend scenario, supporting literature or verified observation, and relationship to the actual treatment. Keep only substantiated problems relevant to the research scope. Different development stages may require different context; illustrate with a stage-specific example. Do not attribute every incorrect output to context management, infer native Claude Code limitations from general LLM studies alone, or claim that this treatment directly measures or resolves context utilization. The classification is agreed as a working direction; individual claims and their evidence are not yet confirmed.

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

### 1.2.3 Empirical Research Gap — structure aligned; evidence pending, 3 December 2026

The primary intended contribution is empirical evidence about the combined context management and memory retention treatment in production frontend development; the technical artifact supports that evaluation. Technical novelty is secondary and must not be claimed without evidence.

Assess the literature along three dimensions: (1) mechanisms investigated, including whether the two focal mechanisms are evaluated jointly; (2) study setting, including benchmarks, isolated programming tasks and production development; and (3) evaluation measures, including the applicability of code quality measures. These dimensions are search directions, not established gaps.

| Paragraph | Agreed direction |
| --- | --- |
| P1 | Introduce representative studies and their actual contributions and findings. |
| P2 | Compare mechanisms, study settings, research designs and outcome measures using a concise evidence-backed table. |
| P3 | State only the specific research gap supported by the reviewed literature, acknowledging relevant counterexamples and the limits of the search. |
| P4 | Explain how the present empirical comparison addresses the supported gap and transition to research objectives. |

Planned figure/table: representative-study comparison table and, if useful, a concise problem–gap–research direction figure. Avoid duplicating the more comprehensive Chapter 2 literature synthesis.

Status: structural direction agreed; substantive gap pending dedicated literature investigation. Do not assert that no comparable research exists. Conduct the investigation separately from the chapter restructuring discussion; store verified sources, comparison matrix, candidate gap wording, counterevidence and remaining uncertainties in a separate research note on the same branch, then reconcile this section and Chapter 2. Continue structural review provisionally without treating the gap as established. Revisit the title, objectives, questions or methodology if the evidence requires a change.

### Planned figures and tables

- 1.2.1: conceptual information acquisition and use diagram, distinguishing retrieval/selection/loading from utilization. Do not represent it as a verified Claude Code internal pipeline.
- 1.2.2: figure showing information continuity within/across sessions and development stages; table mapping substantiated memory retention limitations to potential code quality implications. Verify the scenarios and avoid duplicating Section 1.1.3.
- 1.2.3: concise representative-study comparison table covering mechanisms, study setting and quality measures; reserve comprehensive literature synthesis for Chapter 2.

### Terminology decision — 3 December 2026

Retain context management as the focal research term and keep the title and independent variable unchanged. The researcher clarified that the intervention constructs the external execution environment in which the coding agent operates, rather than modifying the underlying LLM. Context management concerns how information is selected, organized and made available; context utilization concerns how the agent uses the available information. Context utilization may be influenced by external context design without modifying model internals, and terminology overlaps in the literature. Avoid framing the present study, title, objectives, questions, treatment or measurements in terms of context utilization, because this could suggest that the study measures utilization. The term is not banned: use it accurately when citing prior studies and explaining evidence of limitations in how native coding agents use available context. Distinguish missing or poorly managed information from failure to use information already available. In interpreting results, discuss utilization only when necessary as a literature-supported possible explanation, not as a demonstrated mechanism or measured outcome. Code quality outcomes alone cannot establish improved utilization or attribute a failure to it without direct evidence of information availability and use. Verify specific treatment operations against the actual implementation.

Candidate readings for Chapter 2 (not yet a full literature review):
- Anthropic, Effective context engineering for AI agents (https://www.anthropic.com/research/effective-context-engineering-for-ai-agents).
- Liu et al., Lost in the Middle: How Language Models Use Long Contexts (https://arxiv.org/abs/2307.03172).
- Wang et al., Towards an Understanding of Context Utilization in Code Intelligence (https://arxiv.org/abs/2504.08734).
- Liu et al., Context as a Tool: Context Management for Long-Horizon SWE-Agents (https://arxiv.org/abs/2512.22087).

Specific problem claims, actual native behavior and supporting evidence still require review.

## Section-level requirements

Section 1.1 paragraph-level direction is aligned. Section 1.2 subsection and paragraph-level structure is aligned; specific problem claims and research gap evidence remain pending verification. The empirical gap will be investigated separately. Remaining introduction sections are pending discussion.

## Changes required

Pending section-by-section review.

## Evidence required

Pending section-by-section review.

## Open questions

- How should the current introduction structure be revised?
