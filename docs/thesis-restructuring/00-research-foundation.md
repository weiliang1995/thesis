# Phase 0 — Research Foundation

Status: Phase 0 aligned; detailed methodology and chapter-level decisions remain open

## Purpose

Agree on the research boundary and core terminology before reviewing individual chapters.

## Confirmed decisions

Based on the researcher's account of the supervisor discussion on 2 December 2026:

- Limit the study to context management and memory retention in an agent harness. Agent harness engineering is a broader field, not the scope or label of this study.
- Evaluate code quality using E2E test pass rate and defect density.
- Remove delivery efficiency and token consumption from the primary research outcomes.
- Prioritise central research arguments before secondary technical background.
- Use figures and tables extensively across all chapters wherever they clarify substantive content, as required by the supervisor. Plan them at subsection level, retain explanatory prose, and follow the [thesis-wide visual requirements](README.md#thesis-wide-figure-and-table-requirements).

## 0.1 Research Positioning

### Confirmed decision — 3 December 2026

- Adopt option B: context management and memory retention are the focal research mechanisms; the agent harness is the engineering means of implementing them.
- Do not frame the research as an evaluation of the entire harness.
- Use direct, consistent terminology and avoid unnecessary modifiers and compound labels. Prefer "coding agent" when referring to the agent itself, "agent harness", "context management", "memory retention", and "code quality". Distinguish the agent from the software development activity when necessary.
- Experimental conditions must support the intended attribution. The actual treatment configuration and control of other mechanisms remain to be established.

### Working formulation (wording not yet confirmed)

> This study investigates the effects of context management and memory retention in an agent harness on code quality.

| Element | Working position |
| --- | --- |
| Research domain | Coding agent |
| Implementation environment | Agent harness |
| Research focus | Context management and memory retention |
| Evaluation focus | Code quality |
| Measurements | E2E test pass rate and defect density |

A two-condition comparison can evaluate the combined treatment, but cannot isolate the independent effects of its two mechanisms. Final claims must match the actual design.

## 0.2 Context Management and Memory Retention

### Agreed working definitions — 3 December 2026

- **Context management:** Managing the information available to a coding agent during task execution.
- **Memory retention:** Preserving information for subsequent use by a coding agent.

Context management concerns the availability of information for current execution (selection, organisation, loading and updating). Memory retention concerns the continuity of information over time (recording, preservation, persistence and recovery). Retained information can serve as an input to context management; the mechanisms can overlap when information is recovered and loaded into the current context.

### Relationship to RAG

- Retrieval-augmented generation (RAG) is a possible implementation technique, not a synonym for memory retention.
- RAG can retrieve existing knowledge or previously retained information and supply it to the model for generation.
- Memory retention can also be implemented through explicit files, structured task state or checkpoints without semantic retrieval or a vector database.
- A RAM/persistent-storage analogy may aid informal explanation, but it is not a technical equivalence or a claim about access speed.

The working definitions are conceptual, not yet literature-backed operational definitions. Do not restrict memory retention to a particular session boundary or implementation technique at this stage. The actual intra-session, cross-session and cross-task coverage must be established from the experimental implementation. Chapter 2 should substantiate the definitions with literature and Chapter 4 should describe the actual mechanisms.

### Context management versus context utilisation — 3 December 2026

Retain context management as the research term. The treatment operates at the external agent harness level, managing the information available during execution and its retention for subsequent use, without modifying the underlying LLM. Context utilisation concerns how the agent uses the supplied information; external context design may influence utilisation without changing model internals. Do not frame the present study, its objectives, research questions, treatment, outcome measures or contribution in terms of context utilisation; this could imply that utilisation is directly measured. The term is not prohibited: retain it when accurately discussing prior literature or evidence of how native coding agents use available context. In discussion of results, refer to utilisation only when necessary, as a literature-supported possible explanation rather than a measured outcome or established mechanism. Do not infer improved utilisation from E2E test pass rate or defect density alone. Confirm specific treatment operations against the actual implementation.

## 0.3 Baseline and Experimental Environment

### Confirmed decisions — 3 December 2026

Both conditions follow the same development workflow:

1. Requirement understanding
2. Technical document writing
3. Implementation
4. Testing
5. Code review

The development workflow is not the treatment. The difference is the agent harness environment in which the workflow is executed.

| Element | Control condition | Treatment condition |
| --- | --- | --- |
| Coding agent | Claude Code CLI | Claude Code CLI |
| Agent harness | Native agent harness (Claude Code CLI) | Agent harness with the context management and memory retention treatment, built on Claude Code CLI |
| Development workflow | Same five stages | Same five stages |
| Context management and memory retention | Native capabilities | Treatment mechanisms in addition to or modifying native capabilities, as specified by the implementation |

Use "native agent harness" and "treatment agent harness" as working labels, defining the latter explicitly. The baseline is not assumed to lack context or memory capabilities.

The intended comparison holds the development workflow constant while varying the harness environment. Workflow orchestration that implements context management or memory retention may be part of the treatment; unrelated changes in tools, validation, correction, review, or other capabilities must be controlled or accounted for. Identical stage names alone do not establish that these conditions are equivalent.

The two environments should be isolated to avoid treatment-specific information or configuration leaking into the baseline. Exact configuration, workflow enforcement, treatment operations, and evidence of comparability remain to be reviewed in the methodology and experiment chapters. This record describes the agreed design, not verification of historical execution.

## 0.4 Research Variables and Attribution

### Agreed direction — 3 December 2026

The independent variable is the context management and memory retention treatment, not the agent harness as a whole. These two mechanisms are the focal components of one combined intervention in the two-condition design.

| Variable | Operational direction |
| --- | --- |
| Independent variable | Context management and memory retention (native condition vs treatment condition) |
| Dependent variable 1 | E2E test pass rate (%) |
| Dependent variable 2 | Defect density (defects per KLOC of changed code) |
| Analysis dimension | Task complexity (simple, medium, complex) |

The two-condition comparison does not estimate separate effects for context management and memory retention. Causal attribution must remain conditional on the actual design, comparability and threats to validity.

### Common conditions and potential confounders

- Keep the LLM and its configuration, coding agent, development workflow, tool availability, testing procedure and evaluation criteria, and relevant development environment settings comparable across conditions.
- Code review is performed by the agent and is a shared workflow stage, not a research outcome or a separate research focus. The researcher proposes not listing the code review procedure as a standalone control variable. Retain comparable review conditions under the common workflow; do not introduce a treatment-only review or correction mechanism unrelated to context management and memory retention. Confirm the actual review configuration and measurement timing in the methodology chapter.
- Consider developer experience, developer familiarity with the harness, task complexity, codebase complexity, requirement clarity and LLM non-determinism as potential sources of variation or confounding. Exact handling and analysis will be specified in Chapter 3.
- Retain task complexity as a stratification/analysis dimension rather than an experimental intervention. Classification and analysis details remain open.

These are design decisions and proposed controls, not a claim that all conditions have already been verified. Operational definitions, test and defect observation timing, and the feasibility of controlling other mechanisms remain to be established.

## 0.5 Research Boundary

### Confirmed terminology — 3 December 2026

Use **production frontend development** to describe the research scope. Avoid "enterprise frontend development" and unnecessary references to enterprise settings. The actual study setting is frontend development for a production trading system; the trading domain describes the experimental context rather than the general research topic.

| Level | Description |
| --- | --- |
| Research domain | Coding agent |
| Research scope | Production frontend development |
| Experimental context | Frontend development for a production trading system |

### Scope boundaries

The focal treatment is context management and memory retention, evaluated using E2E test pass rate and defect density. Delivery efficiency, token consumption, independent effects of other harness mechanisms, comparisons across models or coding agents, and unmeasured code quality attributes are outside the primary research scope. The two treatment components are not evaluated independently. Other mechanisms may be described when needed to explain the implementation or validity of the comparison.

The participant sample, experimental duration, task complexity classification and generalisability limits remain subject to the methodology review. Findings from the actual study setting should not be generalised to all production frontend development without supporting evidence.

## 0.6 Terminology

### Agreed terminology and writing constraints — 3 December 2026

Use British English throughout the thesis, following the [thesis-wide language standard](README.md#thesis-wide-language-standard). Prefer -ise/-isation spelling and preserve original spelling in quoted material, source titles, names and code.

Use simple, consistent terminology. In particular, **agent harness engineering** refers to a broad engineering field and may be used when discussing that field in background or literature review. Do not use it to label, define, or characterise the scope, objectives, questions, treatment, contribution, or title of this study. Describe the actual research directly as context management and memory retention in an agent harness. An agent harness is the implementation environment, not the entire object of evaluation. Do not claim that the study evaluates or advances agent harness engineering as a whole.

| Preferred term | Intended use |
| --- | --- |
| Coding agent | Agent under study and research domain |
| Agent harness | Execution environment |
| Agent harness engineering | Broader field only; use cautiously when necessary |
| Native agent harness | Control condition |
| Treatment agent harness | Experimental condition; working label pending final wording |
| Context management | Focal mechanism; preferred term when describing the present study |
| Context utilisation | Use when discussing relevant literature or native agent behaviour; not a label for the present study, treatment or measured outcome |
| Memory retention | Focal mechanism |
| Production frontend development | Research scope |
| Development workflow | Shared five-stage development process |
| Code quality | Evaluation focus, limited to selected measures |
| E2E test pass rate | Outcome measure |
| Defect density | Outcome measure |
| Changed LOC | Denominator basis for defect density |
| Task complexity | Stratification/analysis dimension |
| Control group / experimental group | Study conditions, subject to accurate description of participant assignment |
| Quasi-experimental design | Provisional research design pending detailed justification |

Avoid unnecessary compound terms (e.g. harness-based context management, LLM-powered coding agent), enterprise frontend development when referring to this study, software quality as a substitute for code quality, and positive modifiers such as enhanced or improved when not supported by evidence. Use more specific qualifiers when a technical distinction actually requires them.

## Consolidated direction

| Element | Working position | Status |
| --- | --- | --- |
| Research domain | Coding agent | Working terminology |
| Implementation environment | Agent harness | Confirmed role |
| Broader field | Agent harness engineering | Background discussion only |
| Research scope | Production frontend development | Confirmed terminology |
| Experimental context | Frontend development for a production trading system | Study setting |
| Research focus | Context management and memory retention | Confirmed scope |
| Outcome measures | E2E test pass rate and defect density | Confirmed measures; operational definitions pending |
| Research design | Quasi-experimental | Retained provisionally |
| Baseline | Native agent harness (Claude Code CLI) | Confirmed |
| Experimental condition | Treatment agent harness built on Claude Code CLI | Confirmed comparison; technical boundary pending |
| Development workflow | Requirement understanding → technical document writing → implementation → testing → code review | Confirmed common workflow |
| Independent variable | Context management and memory retention (combined treatment) | Confirmed direction |
| Analysis dimension | Task complexity | Retained; classification and analysis pending |
| Participants | Previously proposed nine developers, excluding the researcher | Pending review |
| Chapter structure | Separate experimental implementation/execution chapter | Pending confirmation |

## Changes required

- Realign the title, problem statement, objectives, research questions, methodology, and analysis with the narrowed scope.
- Reduce unrelated background and remove standalone efficiency and token-cost research arguments.
- Review whether experimental conditions allow conclusions specifically about context management and memory retention.
- Treat E2E test pass rate and defect density as selected indicators of code quality rather than exhaustive measures.

## Evidence required

- Empirical evidence of context management and memory retention challenges in coding agents.
- Evidence supporting the selected mechanisms and outcome measures.
- Justification for the actual research design and experimental comparison.

## Open questions

1. What are the operational definitions and actual implementation boundaries of context management and memory retention? The conceptual working definitions are agreed in Section 0.2.
2. How should the treatment configuration isolate the two focal mechanisms, and which other mechanisms must be held constant?
3. How will the combined treatment be operationalised and its attribution justified? The two mechanisms are evaluated jointly, not independently.
4. How should the baseline and experimental environments be isolated while keeping other conditions comparable?
5. What title, problem statement, objectives and research questions best match the actual design? Resolve in Chapter 1.
6. How should task complexity be classified and analysed, and what is the final participant sample?
7. How should both outcome measures be operationalised and analysed?
8. Does the supervisor intend Chapter 4 to cover experimental implementation and execution separately from methodology and results? Confirm programme requirements.

Phase 0 discussion is aligned. Open implementation, measurement, and methodological questions are carried forward to the relevant chapter reviews; no final decisions on them are implied. No manuscript changes or experimental findings are asserted here.
