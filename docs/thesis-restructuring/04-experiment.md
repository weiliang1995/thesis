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
| 4.2 | Information Management System Design | Explain the actual combined intervention, its information lifecycle, operational definitions and mechanisms. |
| 4.3 | Experimental Workflow and Execution | Describe how developers and agents execute each common development stage in both conditions, including measurement checkpoints and QA handoff. |
| 4.4 | E2E Testing Procedure | Explain task-specific test cases, domain modelling as applicable, test-code generation, execution, correction and reporting. |

The four-section direction is agreed; English headings and any subsection numbering remain working proposals. No implementation has been verified by this planning note.

## 4.1 Experimental Environment Setup

Explain how the treatment environment is constructed using Docker and the native Claude Code CLI, while providing enough information about the native condition to establish the reference comparison. Document CLI/model versions, configuration, repository access, mounted paths, persistent storage, credentials/tool permissions and other relevant environment details using actual configuration evidence, with sensitive details removed. Identify how treatment-specific instructions, information indexes, knowledge sources and retained state are isolated from the native condition. Distinguish the intended isolation requirement from the actual achieved isolation; Docker alone does not prove isolation or prevent developer learning/carryover.

Relate the setup to the five control variables agreed in Chapter 3: workflow, tools, skills, repository and LLM model. Explain any differences introduced by containerisation, permissions or runtime configuration that are unrelated to the focal intervention. The intent is comparable underlying capabilities and task-relevant source information, not identical information delivery or identical tool invocations. Do not assert actual mounts, network restrictions, volume layouts or CLI settings before design and configuration review.

Planned visuals: native versus treatment environment diagram showing the Docker boundary, relevant access and storage, and common conditions; configuration comparison table where useful. Use verified implementation details for the final figure.

## 4.2 Information Management System Design

### Structural direction agreed — 4 December 2026

Present the system as an integrated engineering design rather than dividing the implementation into independent context management and memory retention systems. Introduce the overall information system first, then its constituent mechanisms and their interaction. Context management and memory retention are functional research concepts, not necessarily separate storage layers.

The researcher broadly agrees with the following working subsection structure:

| Subsection | Title | Status |
| --- | --- | --- |
| 4.2.1 | Information System Architecture | Overall architecture to be established after the literature review |
| 4.2.2 | Hot Memory Design | Candidate layer; implementation undecided |
| 4.2.3 | Cold Memory Design | Candidate layer; implementation undecided |
| 4.2.4 | Information Lifecycle Management | Information flow, structured stage outputs and continuity mechanisms to be established |
| 4.2.5 | Information Management Enforcement | Hook-based execution and information-specific validation; proposed subsection, detailed design pending |

### Candidate design, not a confirmed implementation

A two-tier information system consisting of a hot application-level key-value store and a cold persistent knowledge store with retrieval-augmented generation (RAG) is the leading candidate design identified by the researcher. Prioritise KV and RAG evidence in the [Chapter 2 literature review](02-literature-review.md), while considering complementary mechanisms and alternatives that fit the study setting. The key-value store is not the model's inference-time KV cache, and RAG is a retrieval and augmentation mechanism rather than a storage system. Do not assume either tier, the storage technology, retrieval method, promotion/demotion rules, persistence boundaries or write-back policy has been selected. Reconsider the subsection names if the architecture changes.

In particular, the distinction between pre-existing project knowledge and information acquired during task execution remains important. A static knowledge source primarily supports information availability; retaining newly acquired information for subsequent use is a distinct function. Whether the cold tier accepts task-acquired knowledge, how such information is validated, updated and isolated, and whether reuse extends across tasks remain open.

### Information enforcement and structured stage continuity — 4 December 2026

The researcher confirmed that Section 4.2 must explain not only information storage and retrieval, but also how required information management operations are enforced and how continuity across workflow stages is maintained. Hooks and structured outputs are candidate implementation mechanisms to investigate and design in conjunction with the leading KV/RAG architecture. The separate 4.2.5 subsection is a working proposal; combine it with 4.2.4 if that communicates the design more clearly.

**Hook-based enforcement.** Describe how event-driven, programmatically controlled operations can retrieve, select, load, record, validate and recover information rather than rely solely on natural-language instructions. Candidate logical triggers include stage entry, stage completion, stage transition, session start/resumption and pre-compaction where applicable. These are logical lifecycle points, not assertions that the study's Claude Code version exposes corresponding native hook events. Review the actual supported hook events, input/output contracts, invocation semantics, failure behaviour and any external stage controller needed. Document which operations are automatically invoked, which can be bypassed or fail, and the actual checks and evidence of execution. Distinguish successful operation and information availability from semantic correctness, model adherence and correct utilisation. Do not claim hooks guarantee the model uses supplied information correctly.

**Structured outputs and information contracts.** Define the structured information produced by each common development stage and required by subsequent stages. Candidate content includes requirement interpretations and business constraints, technical decisions and dependencies, implementation findings and task state, test results and failures, and review findings. Define the actual schema, provenance, validation rules, persistence target, update policy, retrieval/loading triggers and handling of missing or invalid outputs. The candidate lifecycle is produce, validate, persist, retrieve and load; it is not a verified execution sequence. Schema validation establishes structural conformance, not semantic correctness or completeness. Explain how the mechanism maintains continuity across relevant stages or sessions, and how it maps to context management and memory retention without presuming cross-task learning.

**Treatment boundary.** Enforce the information operations required by the focal mechanisms, not unrelated implementation, testing, approval or correction gates that could independently affect code quality. Both conditions should have comparable required stage deliverables, acceptance standards, tools, skills and access to task-relevant source information. Native developers can coordinate equivalent information handoffs using native capabilities; the treatment adds programmatically managed validation, retention and loading of information. The structured output format, common information requirements and any differential automated enforcement must be explicitly justified during the experimental control review. Do not equate comparable stage requirements with identical information-management implementation or force native participants to use the added treatment mechanisms. Keep the initial E2E retry cap and unrelated quality controls comparable. Record actual intervention fidelity and deviations rather than infer compliance from code quality.

Section 4.2 explains the mechanism and information contract design; Section 4.3 shows where and how those mechanisms are applied, what each developer and agent does under the two conditions, and what happens when information is missing. Section 4.4 details the common E2E measurement procedure. Avoid repeating the full five-stage workflow in 4.2. Cross-reference Section 2.1.3 on guidance, enforcement, utilisation and continuity, and Section 2.3 on empirical designs. Verify relevant literature and provider documentation before selecting the implementation.

### Literature-informed design process

Finalise the implementation only after reviewing the relevant Chapter 2 literature and empirical evidence. Do not select technologies first and use the literature merely to justify a predetermined architecture. Relate the evidence to the actual production frontend setting, the native Claude Code capabilities, the combined treatment scope and the control requirements in Chapter 3.

| Chapter 2 section | Design question for 4.2 |
| --- | --- |
| 2.3.1 Information Retrieval and Selection | How should relevant information be retrieved and selected? |
| 2.3.2 Information Organisation and Loading | How should information be organised and loaded into agent context? |
| 2.3.3 Information Persistence and Recovery | How should acquired information be recorded, maintained and recovered? |
| 2.3.4 Comparative Analysis | Which design principles and implementations are appropriate for this production development setting, which require adaptation, and which introduce unnecessary complexity? |

Evaluate candidate mechanisms according to demonstrated evidence, practical fit, implementation feasibility and relevance to the focal intervention. Distinguish literature findings from engineering judgement. The final design may differ from the candidate two-tier architecture.

For the selected mechanisms, explain what is added or changed beyond native Claude Code capabilities, without assuming the native condition has no context or memory mechanisms. Define purpose, inputs, information sources, selection/organisation/loading or recording/persistence/recovery operations, triggers, outputs and use by later stages. Specify within-session, cross-stage, cross-session and cross-task boundaries only where supported by the implementation. Describe overlapping functions and how retained information feeds later context. Do not introduce separate treatment arms or unrelated tool capabilities.

Planned visuals: overall information-system architecture and actual lifecycle/flow diagram, explicitly showing event-driven enforcement and structured stage outputs, with mechanism-to-purpose and native-versus-treatment comparison tables where useful. Include a trigger/operation/input/output/failure-handling table and an example structured information contract or handoff sequence where useful. Use actual schemas, event/configuration evidence and artefacts when available, without inventing implementation details. The architecture and implementation evidence must be established before final diagrams are prepared.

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
- 4.2: broadly agreed system-first structure; review Chapter 2 evidence before selecting the architecture, actual context and memory mechanisms, information sources, boundaries and operational details. Design hook-based information enforcement and structured stage output contracts, verify supported events, distinguish information-specific controls from unrelated workflow/quality gates and decide whether enforcement warrants a separate subsection. Revisit candidate tier names and subsections if the selected design differs.
- 4.3: establish common workflow requirements, stage-by-stage actions for both conditions, manual intervention and common post-measurement correction rules.
- 4.4: establish domain modelling/test case design, shared test oracle and script validation, test execution/report traceability and QA data collection details.

No manuscript changes, implementation verification or experimental findings are asserted.
