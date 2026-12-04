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

Retain quasi-experimental design. Existing Chapter 3 describes a 12-week, non-randomised comparison in which each of two developers uses both conditions on different tasks allocated through normal delivery. Treat these as prior manuscript descriptions to verify, not new facts established by this planning discussion. Revisit assignment, non-equivalence of tasks, learning/carryover, confounding and the rationale for not repeating identical tasks. Reconcile the title's use of "Effects" and comparison-oriented objectives/questions with the actual design and its attribution limits; see [cause-and-effect question](../questions/01-cause-and-effect.md). Exact study period, model version and system facts must be verified.

## 3.2 Participants and Task Assignment — initial decisions and open selection criteria

The researcher confirmed retaining two experienced developers. This supersedes the earlier provisional nine-developer sample. The researcher asked whether to select experienced recent transfers or developers with longer tenure in the study team.

Proposed selection principle (pending researcher confirmation): prefer experienced developers already familiar with the production trading system, its codebase, business rules, engineering workflow and Claude Code, rather than recent transfers still acquiring project-specific knowledge. General software engineering experience and project/domain familiarity are distinct. Reducing onboarding-related variation supports the intended comparison, but the selection narrows applicability to experienced and familiar developers, and human expertise may compensate for limitations of the native harness. Do not choose participants based on observed outcomes, anticipated treatment advantage, or the desire for a more pronounced difference. Establish eligibility and selection timing transparently, and report actual experience, team tenure and relevant coding-agent familiarity. Do not invent numerical eligibility thresholds or claim that seniority guarantees comparable ability.

The two-developer sample is an accepted design direction, not an established statistically adequate sample size. Justify practical feasibility, task counts and repeated observations within developers; distinguish the task-level unit of observation from the number of independent participants. Verify actual participant identities (anonymised), selection process and historical data availability. Do not retrospectively represent a changed sample as a prospective decision if data have already been collected.

Revisit the existing task selection, complexity criteria (anticipated scope, dependencies and uncertainty assessed before implementation), and allocation balancing within developer and complexity level. Confirm the actual criteria and implementation before finalising. Task complexity remains an analysis dimension, not an intervention.

## 3.3 Research Variables and Experimental Controls — agreed initial inventory

| Type | Variable | Direction |
| --- | --- | --- |
| IV | Context management and memory retention | Combined intervention; native versus treatment agent harness |
| DV1 | E2E test pass rate | Percentage of applicable specified test cases reported as passing |
| DV2 | Defect density | Confirmed defects per KLOC of changed code |
| CV | Development workflow | Same five development stages; distinguish treatment-related information operations from unrelated workflow changes |
| CV | Tools | Comparable non-treatment tool inventory, versions, permissions and rules |
| CV | Skills | Comparable non-treatment skill inventory, versions, configuration and usage rules |
| CV | Repository | Comparable repository access, codebase scope and relevant development configuration; not identical task changes or frozen code across all tasks |
| CV | LLM model | Same underlying model and relevant configuration |
| Analysis dimension | Task complexity | Simple, medium, complex; classification and analysis details pending |

Both conditions use Claude Code CLI; confirm relevant version and runtime configuration. The treatment is deployed in an isolated sandbox; isolation must not introduce unrelated capability differences. Shared testing and review requirements, measurement protocols and other common conditions should be documented without silently expanding the agreed control-variable list. Review actual use/deviations where records permit. The old manuscript describes differential enforcement of a three-attempt E2E retry rule (instruction in baseline versus harness rule in treatment). This is a specific potential confound requiring review because unrelated validation enforcement is outside the narrowed treatment. Do not claim equivalence from identical written rules alone.

## 3.4–3.6 — initial direction agreed, details pending

Preserve the relevant existing Jira, GitLab and task-specific JSON/E2E report measurement design as a starting point, not an assertion of verified data. Revisit comparable test coverage, correctness of agent-generated test scripts, defect eligibility/attribution and observation windows, changed LOC calculation, missing records and zero denominators. Primary analysis should address both RQs by task complexity, with sample sizes and developer-level breakdown as appropriate. The choice of statistical methods and treatment of clustered observations must be justified; do not assume independence or adequate power from task count alone. Preserve valid extreme observations and raw defect counts/change sizes. Review the four validity categories, research bias, selection bias, carryover, measurement fidelity and limitations of the small participant sample.

## Chapter 3 and Chapter 4 boundary

Chapter 3 defines and justifies the intended design, participant/task selection, control and measurement protocols, and analysis. Chapter 4 describes operational treatment mechanisms, actual sandbox and common configuration, actual experimental execution, data collection implementation, and deviations from the protocol. Chapter 3 may summarise the intervention sufficiently to define the comparison and cross-refer to Chapter 4 for implementation. Do not claim prospective controls were applied without supporting evidence.

## Planned figures and tables

- 3.1: experimental design figure distinguishing study conditions and the joint intervention, without implying a proven causal relationship.
- 3.2: anonymised participant characteristics and task complexity/assignment criteria tables; report observed allocations separately where appropriate.
- 3.3: variable and control-condition comparison table; include a clear distinction between the focal treatment and common capabilities.
- 3.4: measurement/data source table, formulas and issue-to-record linkage diagram if useful.
- 3.5: analysis workflow and metric-to-RQ alignment table where useful.
- 3.6: threat/mitigation/residual limitation table if it improves clarity.
- Final visual selection, data and placement remain subject to subsection review.

## Open questions and next review

- Start with 3.1: justification of quasi-experimental design and causal wording; verify the actual assignment procedure and study period.
- 3.2: confirm the proposed participant selection principle, actual eligibility and experience/tenure, sample justification, task eligibility and complexity classification.
- 3.3: specify the five control variables, common testing/review protocol, sandbox comparability and intervention fidelity. Resolve whether differential retry enforcement or other non-treatment differences undermine attribution.
- 3.4–3.5: confirm measurement definitions, data sources, observation windows, data preparation, analysis and handling of repeated observations.
- 3.6: confirm mitigation, research bias and ethics/confidentiality requirements.

No manuscript changes or empirical results are asserted. The agreed structure is ready for section-by-section discussion.
