# Phase 3 — Research Methodology

Status: Overall structure and initial decisions agreed; detailed section review in progress

## Purpose

Align the methodology with the [research foundation](00-research-foundation.md), [Introduction](01-introduction.md) and [Literature Review](02-literature-review.md). Review the existing manuscript before rewriting. Follow the [thesis-wide language and visual requirements](README.md). Keep Chapter 3 focused on the research design and its justification, with actual intervention implementation and experiment execution documented in Chapter 4.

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

## 3.1 Research Design — direction agreed, details pending

Retain quasi-experimental design. Existing Chapter 3 describes a 12-week, non-randomised comparison in which each of two developers uses both conditions on different tasks allocated through normal delivery. Treat these as prior manuscript descriptions to verify, not new facts established by this planning discussion. Revisit assignment, non-equivalence of tasks, learning/carryover, confounding and the rationale for not repeating identical tasks. The researcher agreed that necessary overlap with Chapter 1's Research Limitations is appropriate. Chapter 1 introduces constraints and boundaries; 3.1 explains why the chosen design is suitable under these constraints and how the comparison is organised; 3.6 addresses specific threats, actual mitigation and residual risk. Keep the justification concise rather than repeating the limitations verbatim. Non-random allocation must reflect the actual procedure; practical difficulty repeating tasks alone does not establish why random allocation was infeasible. Reconcile the title's use of "Effects" and comparison-oriented objectives/questions with the actual design and its attribution limits; see [cause-and-effect question](../questions/01-cause-and-effect.md). Exact study period, model version and system facts must be verified.

## 3.2 Participants and Task Assignment — initial decisions and open selection criteria

The researcher confirmed retaining two experienced developers. This supersedes the earlier provisional nine-developer sample. The researcher asked whether to select experienced recent transfers or developers with longer tenure in the study team.

Proposed selection principle (pending researcher confirmation): prefer experienced developers already familiar with the production trading system, its codebase, business rules, engineering workflow and Claude Code, rather than recent transfers still acquiring project-specific knowledge. General software engineering experience and project/domain familiarity are distinct. Reducing onboarding-related variation supports the intended comparison, but the selection narrows applicability to experienced and familiar developers, and human expertise may compensate for limitations of the native harness. Do not choose participants based on observed outcomes, anticipated treatment advantage, or the desire for a more pronounced difference. Establish eligibility and selection timing transparently, and report actual experience, team tenure and relevant coding-agent familiarity. Do not invent numerical eligibility thresholds or claim that seniority guarantees comparable ability.

The two-developer sample is an accepted design direction, not an established statistically adequate sample size. Justify practical feasibility, task counts and repeated observations within developers; distinguish the task-level unit of observation from the number of independent participants. Verify actual participant identities (anonymised), selection process and historical data availability. Do not retrospectively represent a changed sample as a prospective decision if data have already been collected.

### Task selection

Retain the original task selection procedure as described in the existing Section 3.1.2, subject to verification against the actual study records. Tasks originate from normal production frontend development work rather than artificial benchmark tasks. Confirm the study period, Jira inclusion criteria and development completion status; report the actual selection process and distinguish task inclusion from availability of individual outcome measurements.

### Task complexity classification — retained, 4 December 2026

The researcher confirmed retaining the original classification in [the existing Section 3.1.2](../../chapters/ch03-research-methodology/3.1.2-task-selection-classification-and-developer-assignment.md), based on anticipated scope, cross-module or system dependencies, and uncertainty, assessed by the technical lead before implementation and study-condition assignment. The requirement is to strengthen the methodological justification, not introduce a new scoring algorithm or time thresholds.

| Complexity level | Existing task characteristics |
| --- | --- |
| Simple | Clear scope, localised changes, and relatively low dependencies and uncertainty. |
| Medium | Multiple related changes or some dependency handling. |
| Complex | Coordination across multiple modules or systems, or high uncertainty. |

These characteristics inform a holistic expert judgement rather than mandatory conjunctive conditions, numeric weights or a validated universal scale. The categories are ordinal, study-specific operational definitions. The classification should not be recalculated from realised development time, E2E results, defect density or other post-treatment observations. Retain common assessment criteria across conditions and the intended balancing within developer and complexity level, subject to confirmation of actual allocation.

### Evidence supporting the classification

- Wood, R. E. (1986). [Task complexity: Definition of the construct](https://doi.org/10.1016/0749-5978(86)90044-0). Organizational Behavior and Human Decision Processes, 37(1), 60–82. The component, coordinative and dynamic dimensions provide a theoretical rationale for considering the constituent parts, coordination demands and changing conditions of tasks. Relate these to scope, dependencies and relevant aspects of uncertainty without asserting that uncertainty is identical to dynamic complexity or that the paper specifies the present three categories.
- Jørgensen, M. (2004). [A review of studies on expert estimation of software development effort](https://www.sciencedirect.com/science/article/pii/S0164121202001565). Journal of Systems and Software. Supports structured, domain-informed expert estimation, including explicit justification, checklists, historical task information and consideration of uncertainty. Effort estimation is not identical to task complexity; this is methodological support for expert judgement, not validation of the proposed scale.
- Wang, A. I., and Arisholm, E. (2009). [The effect of task order on the maintainability of object-oriented software](https://www.sciencedirect.com/science/article/abs/pii/S0950584908000505). Information and Software Technology, 51(2), 293–305. Direct empirical software engineering precedent: task difficulty was assessed a priori using the number and complexity of affected classes and estimated task time. Their setting and difficulty classification differ from this study; do not imply adoption of their exact classification or a validated equivalence between categories.
- Rein, P., Beckmann, T., Krebs, E., Mattis, T., and Hirschfeld, R. (2023). [Too Simple? Notions of Task Complexity used in Maintenance-based Studies of Programming Tools](https://doi.org/10.1109/ICPC58990.2023.00040). ICPC, 254–265. The authors derive factors from 23 selected and 39 surveyed programming-tool studies and adapt a task complexity model to maintenance tasks. Supports explicit multidimensional assessment and acknowledgement that complexity cannot be fully controlled.
- Tanveer, B., Guzmán, L., and Engel, U. M. (2017). [Effort estimation in agile software development: Case study and improvement framework](https://doi.org/10.1002/smr.1862). Journal of Software: Evolution and Process, 29, e1862. Industrial case study with three SAP agile teams, two observations and eleven interviews. Reports that developer experience/knowledge and complexity and impact of changes influence estimates and their accuracy. Supplementary practical evidence for domain-aware expert assessment, including its limitations.

The publication descriptions and accessible abstracts/excerpts were checked on 4 December 2026; inspect full texts and exact relevant passages before final drafting. The papers justify assessment dimensions and methodology, not empirical validation of this specific three-level rubric. 

For 3.2, explain the rationale for complexity stratification, literature supporting task characteristics and expert judgement, the unchanged classification table and actual assessment procedure. Document the lead's relevant experience, timing and available Jira/requirement records supporting the classifications. Where feasible, record brief classification rationales and review consistency independently or against representative historical tasks; only report procedures actually performed. Do not invent inter-rater agreement, retrospective classifications or prospective records. Acknowledge residual within-category differences and subjective misclassification under threats to validity.

### Task assignment to developers — agreed, 4 December 2026

Retain the existing operational assignment principle: the technical lead assigns tasks to developers according to the relevant business domain, estimated workload and team availability. The rationale is to preserve the normal production development process and avoid artificial task assignment that disrupts commercial delivery. Confirm actual practice before describing it as implemented.

### Experimental condition allocation and rationale — agreed, 4 December 2026

Use within-developer, complexity-balanced allocation as a descriptive term for the intended non-random allocation strategy, not as the name of a randomised design or a validated allocation algorithm. Following the existing Section 3.1.2, the technical lead allocates tasks to the native or treatment condition before implementation. Both developers undertake different tasks under both conditions. Within each developer and each pre-assessed complexity category (simple, medium and complex), aim to distribute tasks between the two conditions as evenly as practical. Prioritise balance within developer-by-complexity categories rather than an equal aggregate count alone. Operational requirements may prevent exact balance. Do not use observed code quality or other post-treatment outcomes to determine or revise the assigned condition.

The rationale is threefold:

- **Developer-related confounding:** having each developer work under both conditions reduces the risk of confounding condition with differences in developer experience, ability or familiarity with the trading system.
- **Complexity-related confounding:** balancing allocation within each complexity category reduces the risk that one condition receives a disproportionate share of more difficult tasks.
- **Ecological validity and practical feasibility:** non-random allocation accommodates normal business-domain ownership, workload and delivery constraints in the production environment, rather than disrupting routine work to impose a laboratory allocation procedure.

These measures aim to improve comparability, not to establish equivalent tasks, eliminate selection bias or guarantee causal attribution. Tasks in the same complexity category may differ in domain, difficulty, dependencies and requirement clarity. Non-random assignment, residual imbalance, learning and carryover remain relevant threats; address the actual evidence and residual limitations in 3.6. Report actual assignment timing, rationale and deviations from the intended balance, where records are available. Do not claim a randomised or counterbalanced design without evidence.

### Task distribution — confirmed by the researcher, 4 December 2026

The two participating developers account for 74 tasks in total, distributed by complexity as follows:

| Task complexity | Combined task count |
| --- | ---: |
| Simple | 44 |
| Medium | 21 |
| Complex | 9 |
| **Total** | **74** |

These are aggregate counts across both developers and experimental conditions, as supplied by the researcher. The allocation by developer and condition, and the number of valid observations available for each outcome measure, remain to be confirmed against the task-level records. Do not assume an equal allocation or complete measurement coverage from these totals.

For the manuscript, present Section 3.2 in this order: participant selection and justification; task selection; task complexity classification and its supporting rationale; assignment to developers; allocation to experimental conditions and its rationale; actual task distribution. Include an actual developer-by-complexity-by-condition count table once verified; do not report illustrative balanced allocations as observed data.

## 3.3 Research Variables and Experimental Controls — agreed initial inventory

| Type | Variable | Direction |
| --- | --- | --- |
| IV | Context management and memory retention | Combined intervention; native versus treatment agent harness |
| DV1 | E2E test pass rate | Percentage of applicable specified cases passing in the final valid report of initial developer E2E testing, before business-code correction |
| DV2 | Defect density | Confirmed attributable QA-discovered defects per KLOC of the submitted change |
| CV | Development workflow | Same workflow skill, five stages, structured deliverables, validation gates, common hooks and recovery rules; distinguish treatment-specific information operations |
| CV | Tools | Comparable non-treatment tool inventory, versions, permissions and rules |
| CV | Skills | Comparable non-treatment skill inventory, versions, configuration and usage rules |
| CV | Repository | Comparable repository access, codebase scope and relevant development configuration; not identical task changes or frozen code across all tasks |
| CV | LLM model | Same underlying model and relevant configuration |
| Analysis dimension | Task complexity | Simple, medium, complex; classification and analysis details pending |

### Shared workflow enforcement and baseline definition — confirmed, 4 December 2026

Both conditions use Claude Code CLI configured with the same common workflow skill, tools, skills and applicable validation mechanisms. The native condition retains its native context and memory management, including use of common repository exploration capabilities, without the additional treatment-specific information system. The treatment runs in an isolated sandbox with the same common configuration and the added combined intervention. Both conditions should have comparable access to the original project information, but not to treatment-specific distilled knowledge, indexes or retained state. Confirm relevant CLI/model versions and runtime configuration; sandbox isolation must not introduce unrelated capability differences.

The shared workflow skill specifies structured outputs, stage prerequisites, acceptance criteria, validation gates, hook-based enforcement, and correction/recovery rules. Actual executable hooks/scripts and their behaviour must be comparable for shared responsibilities; natural-language instructions alone are not equivalent to programmatic enforcement. This supersedes the prior design assumption that the native condition receives a prompt-level three-attempt E2E rule while the treatment enforces the limit programmatically. Both conditions should use the same shared mechanism for the initial E2E measurement cap and prohibition on business-code changes during measurement. Implementation and historical compliance remain to be verified. A valid initial E2E report, not a passing threshold, is required for the measurement checkpoint. After recording DV1, normal common correction and recovery can proceed.

Treatment-specific information retrieval, loading, retention and recovery operations may be invoked at common workflow lifecycle points; these implement the focal IV and must not introduce additional business-code approval gates or access to extra original information. The two focal mechanisms are one combined IV, not independent arms. Evaluation and observability retain their native harness mechanisms in both conditions (unmodified); no additional evaluation or observability system is introduced. Constraints, validation and recovery use the shared workflow configuration. Common E2E testing and code review protocols remain comparable across conditions; neither layer is an additional research variable. Retain only necessary records for traceability and treatment fidelity; no additional cache hit, gate pass, recovery count or observability outcomes. Specify implementation in Chapter 4 and document actual deviations. Do not claim equivalence from identical written rules alone.

## 3.4 Data Collection and Measurement — direction agreed, operational details pending

Preserve the relevant existing Jira, GitLab and task-specific JSON/E2E report measurement design as a starting point, not an assertion of verified data. Chapter 3 defines what is measured, calculation formulas, measurement checkpoints, common validity criteria, defect eligibility/attribution and observation windows, changed LOC calculation and handling of missing records and zero denominators. The researcher prefers to discuss the technical design of E2E test correctness and reliability in Chapter 4, particularly its relationship to domain modelling. Chapter 4 should explain how business rules, domain knowledge and expected behaviours are represented and translated into test cases, how generated test scripts are checked against the specified cases, and how the shared protocol is implemented. Domain modelling may support test validity but does not establish it by itself; verify the actual test oracle, expected results and evidence of script correctness. Keep comparable evaluation requirements in Chapter 3 and cross-reference Chapter 4 rather than introduce a treatment-only measurement advantage.

### Agreed task-level measurement checkpoints — 4 December 2026

The researcher clarified that the unit of analysis is a development task, not an individual prompt, model response, session or code-edit iteration. The two dependent variables intentionally measure different stages of the same task and need not refer to the same code snapshot.

1. Complete requirement understanding, technical document writing and the initial business-code implementation under the assigned condition.
2. At the initial developer self-testing stage (not QA testing), retain the first completed business-code version. Generate and execute E2E test code from the task's specified test cases. Permit the initial execution plus at most two additional correction/re-execution loops to correct errors in the test code only. Do not change business code, test-case requirements or expected outcomes during this measurement stage. Report unresolved failures rather than weakening assertions or changing business logic to obtain a pass.
3. Record DV1 from the final valid report of this initial testing phase, including any permitted test-script corrections, using the applicable specified cases as the denominator. This is not necessarily the first raw test run. Preserve the report and identifiable business-code snapshot where feasible. Subsequent business-code fixes and further E2E results must not replace this measured value. Define handling of invalid or unavailable reports and unexecuted cases during the measurement review.
4. After recording DV1, allow the normal investigation and correction of business-code defects, including agent/subagent-assisted fixes based on the test report. Subsequent E2E executions after business-code changes are permitted and do not enter DV1. Re-running affected E2E tests and relevant regression tests after fixes is a recommended engineering practice; whether this is a mandatory common protocol remains to be agreed. Both conditions must have comparable post-measurement correction, review and retesting capabilities and rules, except for justified focal treatment operations. Do not impose the initial three-execution measurement cap on the entire development workflow.
5. Complete the normal development validation and code review, then submit the resulting code to QA. Record the identifiable QA-handoff change and its attributable changed LOC for the defect density denominator. Do not silently include later QA-driven fixes in the denominator for the original handoff.
6. Record DV2 using distinct confirmed QA-discovered defects attributable to the task's submitted change within the agreed observation window, divided by the corresponding changed KLOC. Confirm the defect counting rule, handoff/version boundary, observation duration, data availability and treatment of repeated or reopened defects during the detailed review.

| Measurement | DV1: E2E test pass rate | DV2: Defect density |
| --- | --- | --- |
| Measured artefact | First completed business-code implementation, held unchanged during initial developer E2E testing | Code submitted to QA after normal developer testing, correction and review |
| Observation | Final valid report of the initial testing phase, at most three executions | Confirmed attributable defects discovered by QA in the defined observation window |
| Business-code correction | Prohibited until the initial measurement has been recorded | Permitted before QA handoff |
| Interpretation | Functional correctness of the initial implementation against specified test cases | Observed defects relative to the size of the submitted change |
| Unit of analysis | Task | Task |

The measurements provide complementary but stage-specific quality evidence. Post-measurement repair and validation can alter the final delivered quality; a difference in DV1 need not persist in DV2. Do not interpret their difference as a direct measure of rework, repair effectiveness, development efficiency or context utilisation. Ensure comparable test-case selection, test-script validation, initial retry limits and QA defect observation across conditions. Retain protocol deviations and distinguish measured initial implementation quality from the final quality after normal development correction. Actual execution, report provenance and version traceability must be established in Chapter 4.

## 3.5 Data Analysis — descriptive direction agreed, 4 December 2026

Use basic descriptive comparisons, primarily stratified by simple, medium and complex tasks, to answer both research questions. The researcher explicitly prefers a proportionate analysis of the observed outcomes within the participating team rather than complex statistical testing or broad generalisation. Retain the task as the unit of analysis; repeated tasks from two developers are not independent participant-level replications. Do not infer causality, statistical significance, population-level effects or absence of an effect from descriptive differences alone.

Proposed minimum reporting plan, subject to detailed data review:

- Report eligible and usable task counts by condition and complexity, with missing/excluded measurements and reasons. Show the participant-level allocation and developer breakdown as supporting context where useful; do not treat these as additional research outcomes.
- Summarise the task-level E2E pass rate and defect density separately within each complexity stratum. Use appropriate simple descriptive statistics, such as mean, median and measures of spread; final statistic selection depends on the distributions and subgroup sizes.
- Compare observed differences in original units (percentage points for E2E pass rate, defects per changed KLOC for defect density). Use relative differences only where meaningful. Retain raw confirmed defect counts and changed LOC to aid interpretation. Preserve valid extreme values and distinguish missing observations from zero.
- Avoid pooling heterogeneous complexity strata into a primary overall result or prescribing a pooled defect-density calculation. Do not introduce significance tests, regression models or causal estimates as requirements. Any later change must be justified by the actual design and data, not by whether results look favourable.
- Interpret the magnitude, direction and consistency of observed differences cautiously, especially where there are few tasks, uneven allocation, repeated observations within developers, or no usable observations in a condition/stratum. Findings concern the observed tasks and participants within this team and setting; the design does not establish applicability to the entire team, other developers or other environments.

The descriptive approach is agreed, not a claim that two participants are statistically sufficient. Explain sample feasibility and limitations in 3.2 and 3.6. The exact summaries, data handling and final displays remain subject to the data review.

## 3.6 Threats to Validity — concise standard structure agreed, 4 December 2026

Retain internal, construct, external and conclusion validity as the organisational framework. The researcher does not want a quota of threats or speculative risks included solely to fill the four categories. Include only risks relevant to the actual design, measurement, data and interpretation; explain why each matters, the mitigation actually applied where evidence is available, and the remaining limitation. A short paragraph or table is sufficient where it communicates the necessary information. Avoid duplicating the whole Chapter 1 limitations section or inventing mitigation that was not performed.

Candidate issues to assess (not a mandatory checklist of established threats): non-random assignment and confounding, developer or researcher bias, learning/carryover, unrelated differences in harness conditions, intervention fidelity, validity and comparability of the two measures, the narrow setting and small participant sample, repeated task observations, sparse strata and data quality. Address each material issue in its most relevant category; cross-refer where appropriate rather than repeat. The descriptive analysis limits inferential claims but does not remove conclusion-validity or selection concerns. Verify applicable consent, confidentiality and research ethics requirements separately; do not add a separate section purely to fill space.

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
