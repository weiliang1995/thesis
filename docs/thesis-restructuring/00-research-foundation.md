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

Context management concerns the availability of information for current execution (selection, organisation, loading and updating). Memory retention concerns the continuity of information over time (recording, preservation, persistence and recovery). Retained information can serve as an input to context management; the mechanisms can overlap when information is recovered and loaded into the current context. Both concern information and are not mutually exclusive categories of information. The functional and temporal distinction is consistent with the information lifecycle in [Section 2.1.3](02-literature-review.md). The researcher does not seek to isolate the two mechanisms from one another as independent treatments. The distinction and overlap are agreed at the conceptual level. Precise implementation boundaries and the control of unrelated harness mechanisms remain to be specified in Chapters 3 and 4.

### Relationship to RAG

- Retrieval-augmented generation (RAG) is a possible implementation technique, not a synonym for memory retention.
- RAG can retrieve existing knowledge or previously retained information and supply it to the model for generation.
- Distinguish a pre-existing project knowledge base (requirements, API documentation, source code and rules) from information retained for subsequent execution (task findings, decisions, progress, constraints or feedback). A knowledge base may serve as a memory store, but merely retrieving existing documents does not establish that the agent preserves information acquired during execution. Classify a mechanism by its function and temporal purpose, not its storage technology or file format. The same store or artefact may serve both purposes.
- Memory terminology varies in the literature: Lewis et al. (2020), [Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks](https://arxiv.org/abs/2005.11401), uses non-parametric memory for an external index; Anthropic's [The components of agent memory](https://www.anthropic.com/research/components-of-agent-memory) uses a narrower cross-session definition excluding compaction. The present working definition is not restricted to either convention. Distinguish maintenance of information within a context window, preservation across iterations/stages or context resets, and cross-session/cross-task persistence. Confirm which are implemented in Chapter 4.
- Memory retention can also be implemented through explicit files, structured task state or checkpoints without semantic retrieval or a vector database.
- A RAM/persistent-storage analogy may aid informal explanation, but it is not a technical equivalence or a claim about access speed.

The working definitions are conceptual, not yet literature-backed operational definitions. Do not restrict memory retention to a particular session boundary or implementation technique at this stage. The actual intra-session, cross-session and cross-task coverage must be established from the experimental implementation. Chapter 2 should substantiate the conceptual definitions with literature. The researcher confirmed that the operational definitions of the two treatment mechanisms and their actual implementation boundaries will be specified in Chapter 4 (Experiment). Chapter 3 will establish the experimental design and variable/measurement definitions, with cross-references to Chapter 4 as appropriate.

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
| Agent harness | Native agent harness: Claude Code CLI with the common experimental configuration, retaining native context and memory management | Claude Code CLI in a fully isolated sandbox, with the same common experimental configuration and the additional context management and memory retention intervention |
| Development workflow | Same five stages | Same five stages |
| Context management and memory retention | Native capabilities | Treatment mechanisms in addition to or modifying native capabilities, as specified by the implementation |

Use "native agent harness" and "treatment agent harness" as working labels. Native refers to the absence of the additional focal information-management intervention, not to an entirely unconfigured Claude Code CLI. The native condition may use the shared tools, skills, workflow, validation hooks and native information-management capabilities; the study does not prescribe how the native harness itself constructs context or retains memory beyond the common workflow requirements.

### Shared workflow skill and enforcement — confirmed, 4 December 2026

Both conditions use the same workflow skill, including the five-stage sequence, required structured deliverables, stage prerequisites, validation gates, hook-based enforcement and correction/recovery rules. Shared evaluation criteria and protocols are retained. Common hooks/scripts must provide comparable actual enforcement, rather than merely identical natural-language guidance. Register and verify the executable mechanisms in the relevant runtime; a skill description alone is not proof of enforcement. The treatment may use additional information-specific operations at appropriate lifecycle points to retrieve, load, retain and recover information. Distinguish these from common workflow progression and quality gates. The same workflow contract must not expose the treatment-specific knowledge store or silently impose additional information-management mechanisms on the native condition.

Both conditions have comparable access to original project information and common approved tools, skills and scripts. Treatment-specific derived knowledge, indexes and retained state remain isolated. Do not equate access to the same source information with access to the same derived artefacts. The six-layer architecture is an explanatory framework: only information boundary and memory/state receive the focal intervention. The tool system, execution orchestration, and constraints/validation/recovery use shared configurations for their non-treatment responsibilities. Evaluation and observability retain the native harness mechanisms in both conditions, without an additional evaluation or observability system. Common E2E testing and code review protocols remain part of the shared workflow and research measurement design; they do not constitute an additional layer-five intervention. No new independent variable or outcome measure is introduced. Document the architecture comparison in Chapter 4 and the control rationale in Chapter 3.

The researcher confirmed the intended treatment deployment: Claude Code CLI running in a fully isolated sandbox containing the treatment configuration. The baseline uses Claude Code CLI with the common experimental configuration, without access to treatment-specific derived information, state or configuration. Chapter 3 will establish the conditions required for a comparable experimental comparison; Chapter 4 will document the actual isolation boundary, sandbox configuration, treatment operations and how leakage is prevented. The isolation requirement is agreed, but the implementation and effectiveness of isolation have not been verified. This record describes the agreed design, not verification of historical execution.

## 0.4 Research Variables and Attribution

### Agreed direction — 3 December 2026

The independent variable is the context management and memory retention treatment, not the agent harness as a whole. These two mechanisms are the focal components of one combined intervention in the two-condition design.

| Variable | Operational direction |
| --- | --- |
| Independent variable | Context management and memory retention (native condition vs treatment condition) |
| Dependent variable 1 | E2E test pass rate (%) |
| Dependent variable 2 | Defect density (defects per KLOC of changed code) |
| Analysis dimension | Task complexity (simple, medium, complex) |

The researcher explicitly confirmed that the study evaluates the joint use of context management and memory retention, not their separate effects or their interaction as independently varied factors. No separate mechanism-level treatment arms are required by the agreed research scope. The two-condition comparison does not estimate separate effects for either component. Attribution to the combined treatment, rather than unrelated differences between conditions, must still be justified in Chapter 3 and supported by the implementation documented in Chapter 4. Causal claims remain conditional on the actual design, comparability and threats to validity.

### Common conditions and potential confounders

- Keep the LLM and its configuration, coding agent, development workflow, tool availability, testing procedure and evaluation criteria, and relevant development environment settings comparable across conditions.
- The researcher explicitly agreed to standardise the tools and skills available to participants in both conditions, so that unrelated differences in tool or skill usage do not undermine the comparison. Specify the common permitted inventory, versions, configurations and usage rules in Chapter 3 and document the actual configurations in Chapter 4. Distinguish tools or skills that directly implement the focal treatment from unrelated capabilities; the former may differ only as justified components of the combined intervention. Comparable availability and usage rules do not require identical tool calls for different tasks. Review how actual usage and deviations can be documented where feasible.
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

The researcher confirmed two experienced participants on 4 December 2026, excluding the researcher; the earlier provisional nine-developer sample is superseded. Eligibility, actual participant selection, sample justification, experimental duration, task complexity classification and generalisability limits remain subject to the [methodology review](03-research-methodology.md). Findings from the actual study setting should not be generalised to all production frontend development without supporting evidence.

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
| Baseline | Claude Code CLI with common workflow, tools, skills and validation mechanisms; native context and memory management | Definition confirmed 4 December 2026; actual configuration pending |
| Experimental condition | Treatment agent harness using Claude Code CLI in a fully isolated sandbox | Deployment direction confirmed; implementation and comparability pending |
| Development workflow | Requirement understanding → technical document writing → implementation → testing → code review | Confirmed common workflow |
| Independent variable | Context management and memory retention (combined treatment) | Confirmed direction |
| Analysis dimension | Task complexity | Retained; classification and analysis pending |
| Participants | Two experienced developers, excluding the researcher | Number agreed 4 December 2026; eligibility, selection and sample justification pending |
| Chapter structure | Chapter 3: Research Methodology; Chapter 4: Experiment (implementation and execution); Chapter 5: Results and Discussion | Working structure accepted; supervisor/programme format verification pending |

## Changes required

- Realign the title, problem statement, objectives, research questions, methodology, and analysis with the narrowed scope.
- Reduce unrelated background and remove standalone efficiency and token-cost research arguments.
- Review whether experimental conditions allow conclusions specifically about context management and memory retention.
- Treat E2E test pass rate and defect density as selected indicators of code quality rather than exhaustive measures.

## Evidence required

- Empirical evidence of context management and memory retention challenges in coding agents.
- Evidence supporting the selected mechanisms and outcome measures.
- Justification for the actual research design and experimental comparison.

## Resolution of original open questions — 3 December 2026

The researcher reviewed the eight original questions in this document. Record the dispositions below so that deferred decisions remain traceable in subsequent chapter reviews.

| Original question | Disposition | Decision or follow-up |
| --- | --- | --- |
| 1. Operational definitions and implementation boundaries of the two mechanisms | Deferred to Chapter 4 | Describe the operational treatment mechanisms, their actual boundaries and session/stage coverage in the Experiment chapter. Chapter 2 supplies the literature-backed conceptual definitions. |
| 2. Isolation of focal mechanisms and control of other mechanisms | Principle agreed; operational details deferred | Both mechanisms concern information and can overlap in function. There is no requirement to isolate them as separate interventions. Standardise unrelated tools and skills and keep other non-treatment capabilities comparable across conditions. Specify common inventories and usage rules in Chapter 3, and actual configuration and treatment boundaries in Chapter 4. |
| 3. Combined treatment and attribution | Joint-treatment scope confirmed; implementation and attribution deferred | Evaluate the two mechanisms together, not their independent effects. The design justification and attribution limits belong in Chapter 3; operational implementation belongs in Chapter 4. |
| 4. Baseline and treatment isolation | Deployment direction confirmed | Native Claude Code CLI versus Claude Code CLI configured with the treatment within a fully isolated sandbox. Actual isolation, prevention of leakage and comparability require documentation and verification in Chapters 3 and 4. |
| 5. Title, problem statement, objectives and research questions | Addressed in Chapter 1 planning | Refer to [01-introduction.md](01-introduction.md) for the aligned structure and working wording. The outstanding cause-and-effect wording question remains open there pending review of the design. |
| 6. Task complexity and participant sample | Participant number agreed; details deferred to Chapter 3 | Retain two experienced developers instead of the earlier provisional nine. Confirm eligibility, selection and sample justification, and review task classification and analysis in [Chapter 3](03-research-methodology.md). |
| 7. Outcome operationalisation and analysis | Deferred to Chapter 3 | Specify research design, measurement protocols, denominators, observation windows and analysis of E2E test pass rate and defect density. |
| 8. Separate Experiment chapter | Working direction accepted | Chapter 4 covers experimental implementation and execution separately from methodology and results. The researcher's qualified agreement is not a formal confirmation of supervisor intent or programme requirements; verify these later. |

## Open questions and deferred review items

- **Chapter 3 (original Q2–Q4, Q6–Q7; cross-chapter review on 4 December 2026):** confirm common conditions (including permitted tools, skills, versions, configurations and usage rules) and potential confounders, justify the combined-treatment comparison and attribution limits, review existing task complexity definitions and participant sample, and specify outcome operationalisation and analysis. Explicitly address whether sandbox differences unrelated to the intervention can affect comparability; standardise non-treatment tools, skills and usage rules; review participant/task assignment and confounding; define comparable E2E test cases, coverage, script generation/validation and measurement timing; define defect eligibility, attribution, observation window and changed-LOC denominator; and plan treatment-fidelity checks using available evidence. Distinguish delivery of the intervention from agent adherence and correct utilisation, without introducing additional primary outcomes.
- **Chapter 4 (original Q1–Q4):** document the operational definitions, treatment configuration, actual sandbox isolation boundary, tool/skill configurations and implementation of both mechanisms, with evidence of comparability and implementation fidelity as available.
- **Chapter 1 / cross-chapter review (original Q5):** resolve the remaining cause-and-effect wording question after Chapter 3 and verify final alignment.
- **Chapter structure / programme format (original Q8):** verify the provisional separate Experiment chapter against supervisor and programme requirements.

Phase 0 discussion remains aligned. The decisions above record the agreed scope and deployment direction, not verified historical execution. Deferred methodological and implementation questions remain open until their relevant chapter reviews. No manuscript changes or experimental findings are asserted here.
