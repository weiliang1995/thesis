# Phase 4 — Experiment

Status: Four-section structure proposed by the researcher; detailed design review in progress.

## Purpose

Document how the methodology established in [Chapter 3](03-research-methodology.md) is operationalised, especially the combined context management and memory retention intervention. Chapter 4 should describe the actual environment, intervention mechanisms, common workflow and E2E testing procedure, not repeat the literature review or become a general harness architecture manual. Chapter numbering remains subject to supervisor and programme requirements.

## Confirmed structural direction — 4 December 2026

- Start with the treatment environment setup, including the proposed use of Docker to run Claude Code CLI in an isolated environment.
- Do not include a standalone general Agent Harness Architecture section. Introduce only the implementation architecture necessary to explain the focal mechanisms or environment.
- Discuss context management and memory retention together in one main section, with detailed internal organisation to be agreed after reviewing the mechanisms.
- Explain the experimental workflow stage by stage, specifying developer and agent activities under both native and treatment conditions.
- Finish with the E2E testing procedure, including developer self-testing rather than QA testing. Preserve both measurement checkpoints agreed in Chapter 3.

## Working structure

| Section | Title | Responsibility |
| --- | --- | --- |
| 4.1 | Experimental Environment Setup | Describe the native environment as the reference, the Docker-based treatment environment and isolation/comparability of the two conditions. |
| 4.2 | Context Management and Memory Retention Design | Explain the actual combined intervention, its information lifecycle, operational definitions and mechanisms. |
| 4.3 | Experimental Workflow and Execution | Describe how developers and agents execute each common development stage in both conditions, including measurement checkpoints and QA handoff. |
| 4.4 | E2E Testing Procedure | Explain task-specific test cases, domain modelling as applicable, test-code generation, execution, correction and reporting. |

The four-section direction is agreed; English headings and any subsection numbering remain working proposals. No implementation has been verified by this planning note.

## 4.1 Experimental Environment Setup

Explain how the treatment environment is constructed using Docker and the native Claude Code CLI, while providing enough information about the native condition to establish the reference comparison. Document CLI/model versions, configuration, repository access, mounted paths, persistent storage, credentials/tool permissions and other relevant environment details using actual configuration evidence, with sensitive details removed. Identify how treatment-specific instructions, information indexes, knowledge sources and retained state are isolated from the native condition. Distinguish the intended isolation requirement from the actual achieved isolation; Docker alone does not prove isolation or prevent developer learning/carryover.

Relate the setup to the five control variables agreed in Chapter 3: workflow, tools, skills, repository and LLM model. Explain any differences introduced by containerisation, permissions or runtime configuration that are unrelated to the focal intervention. The intent is comparable underlying capabilities and task-relevant source information, not identical information delivery or identical tool invocations. Do not assert actual mounts, network restrictions, volume layouts or CLI settings before design and configuration review.

Planned visuals: native versus treatment environment diagram showing the Docker boundary, relevant access and storage, and common conditions; configuration comparison table where useful. Use verified implementation details for the final figure.

## 4.2 Context Management and Memory Retention Design

Explain what is added or changed beyond native Claude Code capabilities, without assuming the native condition has no context or memory mechanisms. Define each mechanism operationally: purpose, inputs, information sources, selection/organisation/loading or recording/persistence/recovery operations, triggers, outputs and use by later stages. Distinguish existing project knowledge from information acquired during task execution. Specify within-session, cross-stage, cross-session and cross-task boundaries only where supported by the implementation. Describe how memory feeds subsequent context and acknowledge overlapping functions.

Proposed subsection structure for discussion, not yet confirmed:

- 4.2.1 Context Management: information organisation, indexing, retrieval, selection and loading, as applicable.
- 4.2.2 Memory Retention: task information recording, persistence, maintenance and recovery, as applicable.
- 4.2.3 Integration of Context and Memory: joint operation and information lifecycle across development stages.

Avoid unnecessary duplication between these subsections; revise the internal structure if actual implementation is better explained through a single integrated lifecycle. Do not introduce unverified mechanisms or separate treatment arms. Trace design decisions to relevant Chapter 2 evidence and Chapter 3 requirements. Define treatment-specific tools or skills only when they implement the focal intervention.

Planned visuals: actual information lifecycle/flow diagram showing how context and retained information enter agent execution, what is recorded, and how it is recovered; mechanism-to-purpose and native-versus-treatment comparison table where useful. The actual design and sources must be reviewed before preparing final diagrams.

## 4.3 Experimental Workflow and Execution

Describe how each participating developer carries out the same five development stages in both conditions. For every stage, identify relevant inputs, developer actions, agent actions, information handling and outputs. The native condition relies on developers coordinating information and activities with native Claude Code capabilities; the treatment condition uses the configured context management and memory retention mechanisms. Establish a fair common task information source, common stage requirements and permitted intervention rules without requiring identical prompts or tool calls. Specify the actual use of subagents and common correction/review capabilities rather than treating all orchestration differences as part of the focal intervention.

| Stage | Common purpose |
| --- | --- |
| Requirement Understanding | Establish task requirements and relevant business constraints. |
| Technical Document Writing | Document technical approach and implementation requirements. |
| Implementation | Produce the initial complete business-code implementation. |
| Testing | Developer self-testing; record the initial E2E outcome before business-code fixes, then allow normal correction and subsequent validation. |
| Code Review | Review the resulting code and prepare the task for normal QA handoff. |

The stage details, artefact names, instructions and permitted manual interventions remain to be discussed. Describe task allocation and actual execution only to the extent necessary to establish what happened, cross-referring to Chapter 3 for the design rationale. Show the transition from developer self-testing to QA handoff and the defect observation checkpoint; QA testing is distinct from developer testing. Record material protocol deviations and intervention fidelity where evidence permits.

Planned visuals: side-by-side workflow or swimlane diagram of developer/agent activities in both conditions, with the E2E and QA-handoff measurement checkpoints; stage comparison table of inputs, actions and outputs. Base final figures on actual execution.

## 4.4 E2E Testing Procedure

Explain how task-specific test cases and expected behaviours are specified, including the relationship to domain modelling where applicable. Establish common test-case selection, expected results, test-code generation, execution and validation rules across conditions. Discuss how generated scripts are checked against the intended cases, not merely whether the generated test code runs. Domain modelling can support test-case validity but is not by itself evidence that scripts are correct.

Preserve the agreed initial E2E measurement protocol: execute the initial test, allow at most two additional test-script correction/re-execution loops, prohibit modification of business code or test-case expectations during measurement, and retain the final valid initial report. After recording DV1, permit normal analysis of failures and business-code fixes, including subagent-assisted correction; subsequent E2E results do not overwrite DV1. Whether post-fix retesting is mandatory remains open. QA defect density is based on the submitted change and the agreed QA observation window, not the initial E2E snapshot.

Discuss actual JSON test-case format, Playwright MCP and other tools only as verified from the implementation. Include data/report traceability to the task and business-code version, and cross-reference Chapter 3 for the metric formulas, missing/invalid record handling and analysis. Describe the practical QA-handoff/defect data collection interface in 4.3 or 4.4 where relevant, without creating a separate architecture or measurement section by default.

Planned visuals: initial E2E execution and correction-loop flowchart, distinguishing test-code correction from subsequent business-code correction; anonymised example test case/report mapping or table if actual artefacts can be used. Do not use invented empirical results.

## Next review and open questions

- Start with 4.1: confirm actual Docker deployment, native environment, repository and configuration access, persistent state and isolation controls.
- 4.2: establish actual context and memory mechanisms, information sources, boundaries, operational details and final subsection organisation.
- 4.3: establish common workflow requirements, stage-by-stage actions for both conditions, manual intervention and common post-measurement correction rules.
- 4.4: establish domain modelling/test case design, shared test oracle and script validation, test execution/report traceability and QA data collection details.

No manuscript changes, implementation verification or experimental findings are asserted.
