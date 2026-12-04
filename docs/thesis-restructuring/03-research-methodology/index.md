# Phase 3 — Research Methodology

## References

- [3.1 — Quasi-experimental design](3.1-research-design.md)
- [3.2 — Participants, complexity and task allocation](3.2-participants-and-task-assignment.md)
- [3.3 — Variables and shared controls](3.3-research-variables-and-experimental-controls.md)
- [3.4 — E2E and defect measurement](3.4-data-collection-and-measurement.md)
- [3.5 — Descriptive analysis](3.5-data-analysis.md)
- [3.6 — Threats to validity](3.6-threats-to-validity.md)

- [Restructuring index](../README.md)


Status: Overall structure and initial decisions agreed; detailed section review in progress

## Purpose

Align the methodology with the [research foundation](../00-research-foundation/index.md), [Introduction](../01-introduction/index.md) and [Literature Review](../02-literature-review/index.md). Review the existing manuscript before rewriting. Follow the [thesis-wide language and visual requirements](../README.md). Keep Chapter 3 focused on the research design and its justification, with actual intervention implementation and experiment execution documented in Chapter 4.

## Confirmed decisions — 4 December 2026

- Retain the quasi-experimental research design; detailed justification, task allocation and attribution remain to be reviewed in 3.1.
- Retain two participating developers rather than the previously proposed nine. Select experienced developers; the specific experience and team-familiarity eligibility criteria and actual participants remain open. Exclude the researcher as a participant in accordance with the previously agreed research-bias boundary.
- Independent variable: the joint context management and memory retention intervention, represented by the native versus treatment agent harness conditions. Do not estimate individual mechanism effects.
- Dependent variables: E2E test pass rate and defect density (defects per KLOC of changed code).
- Control variables explicitly identified by the researcher: development workflow, tools, skills, repository and LLM model. Operationalise these in 3.3. Common evaluation protocols and measurement standards must also be comparable; do not automatically introduce additional standalone control variables. Distinguish non-treatment tools/skills from those that directly implement the intervention.
- The researcher accepts the proposed section responsibilities, the data analysis direction and the division of experimental procedure between Chapters 3 and 4. Detailed methods and verified execution facts remain open.
- Remove efficiency and token consumption as primary outcomes. Retain only process evidence needed for protocol checks and interpretation, if available and justified.
- Use basic descriptive analysis, primarily stratified by task complexity. Interpret findings as context-specific observations from the participating developers and team; do not seek population-level inference or introduce complex statistical analyses merely to make the study appear more rigorous.
- Retain the four validity categories, discussing substantive and relevant threats only, with actual mitigations and residual limitations. Do not invent threats or require a fixed number per category.

## Agreed working structure

| Section | Title | Responsibility |
| --- | --- | --- |
| 3.1 | Research Design | Justify the quasi-experimental design, study setting, comparison conditions, non-random allocation and limits of attribution. |
| 3.2 | Participants and Task Assignment | Explain participant eligibility and selection, sample rationale, task eligibility, prospective complexity classification and allocation of tasks, developers and study conditions. |
| 3.3 | Research Variables and Experimental Controls | Define IV, DVs, control variables and task complexity as an analysis dimension; establish the common protocol, other influencing factors and intervention fidelity requirements. |
| 3.4 | Data Collection and Measurement | Define the measures, observation unit, formulas, sources, eligibility, measurement timing and data collection protocol. |
| 3.5 | Data Analysis | Establish data preparation, task-level descriptive comparisons, stratification by complexity, developer-level checks and justified analytical methods. |
| 3.6 | Threats to Validity | Retain internal, construct, external and conclusion validity; explain mitigation and residual limitations. Consider ethics, consent and confidentiality requirements at an appropriate location. |

## Chapter 3 and Chapter 4 boundary

Chapter 3 defines and justifies the intended design, participant/task selection, control and measurement protocols, and analysis. Chapter 4 describes operational treatment mechanisms, actual sandbox and common configuration, actual experimental execution, data collection implementation, and deviations from the protocol. Chapter 3 may summarise the intervention sufficiently to define the comparison and cross-refer to Chapter 4 for implementation. Do not claim prospective controls were applied without supporting evidence.

## Planned figures and tables

- 3.1: experimental design figure distinguishing study conditions and the joint intervention, without implying a proven causal relationship.
- 3.2: anonymised participant characteristics and task complexity/assignment criteria tables; report observed allocations separately where appropriate.
- 3.3: variable and control-condition comparison table; include a clear distinction between the focal treatment and common capabilities.
- 3.4: measurement/data source table, formulas, and task-level timeline showing the initial developer E2E measurement checkpoint, subsequent business-code correction/retesting, QA handoff and defect observation; issue-to-record linkage diagram if useful.
- 3.5: analysis workflow and metric-to-RQ alignment table where useful.
- 3.6: threat/mitigation/residual limitation table if it improves clarity.
- Final visual selection, data and placement remain subject to subsection review.

## Open questions and next review

- 3.1: retain concise quasi-experimental design justification with appropriate overlap with Chapter 1 limitations; verify actual assignment procedure and study period. Reconcile title/RO/RQ causal wording after design review.
- 3.2: confirm the proposed participant selection principle, actual eligibility and experience/tenure, sample justification, task eligibility and allocation. Existing complexity categories are retained; verify supporting full-text literature and evidence of actual assessment procedure and consistency.
- 3.3: five control variables and common workflow skill with executable validation gates/hooks and recovery agreed; verify the implementation of comparable shared enforcement, testing/review protocol, sandbox comparability and intervention fidelity, including the common initial E2E attempt cap.
- 3.4: measurement checkpoints agreed; confirm common validity criteria, report/snapshot traceability, QA-handoff changed LOC, attributable defect counting, observation windows and data handling. Discuss domain modelling, test-case derivation and script validation implementation in Chapter 4. Decide whether post-fix retesting is a mandatory common development protocol.
- 3.5: descriptive complexity-stratified analysis agreed; finalise summary statistics, displays and handling of missing data and repeated observations when reviewing actual data.
- 3.6: four validity categories agreed; identify material threats and actual mitigation without padding. Verify ethics/confidentiality requirements.

No manuscript changes or empirical results are asserted. The agreed structure is ready for section-by-section discussion.
