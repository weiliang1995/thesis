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
| 4.2.4 | Information Lifecycle Management | Information retrieval routing, loading, recording, maintenance and recovery mechanisms to be established |
| 4.2.5 | Information Management Enforcement | Hook-based execution and information-specific validation; proposed subsection, detailed design pending |

### Candidate design, not a confirmed implementation

A two-tier information system consisting of a hot application-level key-value store and a cold persistent knowledge store with retrieval-augmented generation (RAG) is the leading candidate design identified by the researcher. Prioritise KV and RAG evidence in the [Chapter 2 literature review](02-literature-review.md), while considering complementary mechanisms and alternatives that fit the study setting. The key-value store is not the model's inference-time KV cache, and RAG is a retrieval and augmentation mechanism rather than a storage system. Do not assume either tier, the storage technology, retrieval method, promotion/demotion rules, persistence boundaries or write-back policy has been selected. Reconsider the subsection names if the architecture changes.

In particular, the distinction between pre-existing project knowledge and information acquired during task execution remains important. A static knowledge source primarily supports information availability; retaining newly acquired information for subsequent use is a distinct function. Whether the cold tier accepts task-acquired knowledge, how such information is validated, updated and isolated, and whether reuse extends across tasks remain open.

### Information enforcement and retrieval routing — 4 December 2026

The researcher clarified that Section 4.2 concerns the information management mechanisms, whereas shared workflow continuity, stage requirements and structured stage output contracts belong in Section 4.3. Both conditions use the same development workflow. Hooks and structured representations remain candidate implementation mechanisms for the information system, but do not define a treatment-only development workflow. The separate 4.2.5 subsection is a working proposal; combine it with 4.2.4 if that communicates the design more clearly.

**Hook-based enforcement.** Describe how event-driven, programmatically controlled operations can retrieve, select, load, record, validate and recover information rather than rely solely on natural-language instructions. Candidate logical triggers include stage entry, stage completion, stage transition, session start/resumption and pre-compaction where applicable. These are logical lifecycle points, not assertions that the study's Claude Code version exposes corresponding native hook events. Review the actual supported hook events, input/output contracts, invocation semantics, failure behaviour and any external stage controller needed. Document which operations are automatically invoked, which can be bypassed or fail, and the actual checks and evidence of execution. Distinguish successful operation and information availability from semantic correctness, model adherence and correct utilisation. Do not claim hooks guarantee the model uses supplied information correctly.

**Prioritised retrieval with fallback — candidate design.** A common workflow step may require the agent to establish relationships between relevant domain models, business rules and dependencies before implementation. The requirement is identical in both conditions; the information acquisition mechanisms differ. The researcher proposed a treatment retrieval path that first consults the hot KV store, then the cold knowledge store through RAG, and otherwise falls back to common retrieval capabilities such as CodeGraph, Codebase Memory and Bash, supplied through the common MCP tools, skills or scripts as applicable. The native condition uses those common retrieval capabilities and native Claude Code information-management features without the treatment-specific KV/RAG mechanisms. These named tools are illustrative candidates, not a verified or final inventory.

```text
Treatment retrieval (illustrative):
    if relevant hot-cache information is available and sufficient:
        retrieve from the hot KV store
    else if relevant cold-store information is available and sufficient:
        retrieve through RAG
    else:
        retrieve through common tools, skills or scripts

Native retrieval (illustrative):
    use native capabilities and common tools, skills or scripts
```

This is a proposed routing policy, not a confirmed algorithm or evidence of effectiveness. Review relevance, sufficiency, freshness, provenance, conflicts, partial hits and fallback behaviour before finalising. The final mechanism may combine sources rather than treating them as mutually exclusive. Explain how retrieved information is loaded and how newly acquired information is recorded, maintained and recovered, including hook-based enforcement where appropriate. The storage schema and persistence of structured information are 4.2 concerns; the common deliverable schema, stage prerequisites and handoff requirements are 4.3 concerns. Do not claim that availability, successful retrieval or structural validation guarantees semantic correctness.

**Treatment boundary.** Both conditions must have comparable required stage deliverables, acceptance standards, tools, skills and task-relevant source information. The candidate hot KV store and cold RAG retrieval system are treatment-specific mechanisms; common CodeGraph, Codebase Memory, Bash and other approved tools/skills/scripts remain available to both conditions. Common tools may themselves provide information retrieval or memory functionality; do not characterise the native condition as lacking context or memory. Enforce focal information operations in the treatment, while applying common workflow prerequisites and unrelated quality controls comparably in both conditions. Specify whether common stage requirements are enforced programmatically or through another comparable protocol, and record actual deviations. Do not introduce new treatment-only domain modelling, business-code approval, testing or correction gates.

Section 4.2 explains the information system, retrieval routing, storage/recording/loading and information-specific enforcement. Section 4.3 defines the shared workflow, stage prerequisites, structured outputs and continuity, and shows where both conditions invoke their available information mechanisms. Section 4.4 details the common E2E measurement procedure. Cross-reference Section 2.1.3 on guidance, enforcement, utilisation and continuity, and Section 2.3 on empirical designs. Verify relevant literature and provider documentation before selecting the implementation.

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

Planned visuals: overall information-system architecture, retrieval-routing/fallback diagram distinguishing treatment-specific layers from common retrieval tools, and actual information lifecycle/flow diagram showing event-driven enforcement. Include a trigger/operation/input/output/failure-handling table and storage-schema example where useful. Use actual configuration and artefacts when available. Place the shared stage handoff and structured deliverable diagrams in 4.3 rather than duplicating them here. Final diagrams require verified implementation evidence.

## 4.3 Experimental Workflow and Execution

Describe how each participating developer carries out the same five development stages in both conditions. For every stage, identify relevant inputs, developer actions, agent actions, information handling and outputs. The native condition relies on developers coordinating information and activities with native Claude Code capabilities; the treatment condition uses the configured context management and memory retention mechanisms. Establish a fair common task information source, common stage requirements and permitted intervention rules without requiring identical prompts or tool calls. Specify the actual use of subagents and common correction/review capabilities rather than treating all orchestration differences as part of the focal intervention.

| Stage | Common purpose |
| --- | --- |
| Requirement Understanding | Establish task requirements and relevant business constraints. |
| Technical Document Writing | Document technical approach and implementation requirements. |
| Implementation | Produce the initial complete business-code implementation. |
| Testing | Developer self-testing; record the initial E2E outcome before business-code fixes, then allow normal correction and subsequent validation. |
| Code Review | Review the resulting code and prepare the task for normal QA handoff. |

### Shared workflow continuity and structured stage outputs — 4 December 2026

Workflow continuity belongs in 4.3 and is a common experimental requirement, not a separate treatment. Define stage prerequisites, required information, common structured deliverables, output validation and handoff to later stages for both conditions. For example, prior to implementation both conditions must establish relevant domain model relationships, business rules and dependencies; the treatment may obtain that information through the candidate KV/RAG/fallback mechanism described in 4.2, whereas the native condition uses its native capabilities and common MCP tools, skills and scripts. The information-acquisition mechanism differs, not the required domain analysis or deliverable standard.

Define actual structured output contracts and required fields for each stage, the common acceptance criteria and procedure for missing or invalid outputs, and how developers or agents make preceding stage outputs available to subsequent stages. Candidate content includes requirements and business constraints, technical decisions and dependencies, implementation findings, test reports and review findings. The native developer coordinates handoffs through native capabilities; the treatment may use programmatic persistence, retrieval and loading as explained in 4.2. Distinguish structural conformance from semantic correctness. Establish comparable shared workflow gates and rules, not treatment-only domain modelling or quality gates. The actual schemas, gating implementation and information routing remain undecided.

The stage details, artefact names, instructions and permitted manual interventions remain to be discussed. Describe task allocation and actual execution only to the extent necessary to establish what happened, cross-referring to Chapter 3 for the design rationale. Show the transition from developer self-testing to QA handoff and the defect observation checkpoint; QA testing is distinct from developer testing. Record material protocol deviations and intervention fidelity where evidence permits.

Planned visuals: side-by-side workflow or swimlane diagram of developer/agent activities in both conditions, with shared stage prerequisites, structured outputs and handoffs, the E2E and QA-handoff measurement checkpoints; stage comparison table of inputs, actions and outputs; anonymised structured output example or common stage contract where useful. Cross-reference 4.2 retrieval routing instead of duplicating its mechanism diagram. Base final figures on actual execution.

## 4.4 E2E Testing Procedure

Explain how task-specific test cases and expected behaviours are specified, including the relationship to domain modelling where applicable. Establish common test-case selection, expected results, test-code generation, execution and validation rules across conditions. Discuss how generated scripts are checked against the intended cases, not merely whether the generated test code runs. Domain modelling can support test-case validity but is not by itself evidence that scripts are correct.

Preserve the agreed initial E2E measurement protocol: execute the initial test, allow at most two additional test-script correction/re-execution loops, prohibit modification of business code or test-case expectations during measurement, and retain the final valid initial report. After recording DV1, permit normal analysis of failures and business-code fixes, including subagent-assisted correction; subsequent E2E results do not overwrite DV1. Whether post-fix retesting is mandatory remains open. QA defect density is based on the submitted change and the agreed QA observation window, not the initial E2E snapshot.

Discuss actual JSON test-case format, Playwright MCP and other tools only as verified from the implementation. Include data/report traceability to the task and business-code version, and cross-reference Chapter 3 for the metric formulas, missing/invalid record handling and analysis. Describe the practical QA-handoff/defect data collection interface in 4.3 or 4.4 where relevant, without creating a separate architecture or measurement section by default.

Planned visuals: initial E2E execution and correction-loop flowchart, distinguishing test-code correction from subsequent business-code correction; anonymised example test case/report mapping or table if actual artefacts can be used. Do not use invented empirical results.

## Next review and open questions

- Start with 4.1: confirm actual Docker deployment, native environment, repository and configuration access, persistent state and isolation controls.
- 4.2: broadly agreed system-first structure; review Chapter 2 evidence before selecting the architecture, actual context and memory mechanisms, information sources, boundaries and operational details. Design hook-based information enforcement, storage and retrieval routing (candidate hot KV, cold RAG and common-tool fallback), verify supported events and distinguish information-specific controls from unrelated workflow/quality gates. Decide whether enforcement warrants a separate subsection. Revisit candidate tier names and subsections if the selected design differs.
- 4.3: establish common workflow requirements, stage prerequisites (including domain modelling before implementation as applicable), structured output contracts, validation and handoffs, stage-by-stage actions for both conditions, manual intervention and common post-measurement correction rules.
- 4.4: establish domain modelling/test case design, shared test oracle and script validation, test execution/report traceability and QA data collection details.

No manuscript changes, implementation verification or experimental findings are asserted.
