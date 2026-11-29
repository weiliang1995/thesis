# Thesis Glossary

Shared vocabulary for the active thesis. Add or revise entries after researcher confirmation using [research-terminology](../skills/research-terminology/SKILL.md) and its [entry format](../skills/research-terminology/references/glossary-format.md).

## Study conditions

Use these study-specific definitions when writing or reviewing the workflow comparison. See [Research Variables](../../chapters/ch03-research-methodology/3.1.3-research-variables.md) for methodological context.

For this study, `Claude Code CLI` refers to the underlying tool; `Trade-Harness` refers to this project's configuration or, when the context is the comparison, its experimental condition. This distinction was confirmed by the researcher on 2026-11-29; see [terminology review TA-008](../../research/terminology-review.md#ta-008-agentharnessworkflow-和研究条件的指称).

**Usage clarification — confirmed by the researcher on 2026-11-29:** Trade-Harness provides an `orchestration layer` on top of the native Claude Code CLI. A `development workflow` is the organisation and execution of development activities supported by the configured tools and mechanisms. The study evaluates the effectiveness of the orchestration layer provided by Trade-Harness through a comparison of development workflows under the defined study conditions. This comparison assesses the overall configured condition; it does not isolate the contribution of each orchestration mechanism. See the [Introduction](../../chapters/ch01-introduction/1-introduction.md) and [Research Variables](../../chapters/ch03-research-methodology/3.1.3-research-variables.md). These phrases describe distinct aspects of the study rather than interchangeable names for Trade-Harness.

### Baseline

**Status** — Confirmed by the researcher.

Developers use the native Claude Code CLI directly.

### Trade-Harness (Experimental Condition)

**Status** — Confirmed by the researcher.

Developers use Trade-Harness, which is configured on top of the native Claude Code CLI within a fully isolated sandbox.

The sandbox runs in a separate container, confirmed by the researcher on 2026-11-29. Its specific isolation boundaries and shared resources remain to be clarified. See [terminology review TA-006](../../research/terminology-review.md#ta-006-sandbox-的技术边界待补).

## Computational resource cost

### LLM token cost per resolved issue

- **Status:** Confirmed by the researcher on 2026-11-29.
- **Conceptual definition:** The study's formal outcome metric for LLM token cost.
- **Operational definition:** Cost per resolved issue, expressed in USD; the existing calculation is described in the [computational resource cost metrics](../../chapters/ch03-research-methodology/3.2.3-computational-resource-cost-metrics.md) and [analysis method](../../chapters/ch03-research-methodology/3.2.5-data-preparation-and-analysis.md).
- **Distinctions / aliases:** Token counts are supplementary descriptive information and have a different unit from USD cost. Their specific descriptive summaries remain to be specified.
- **Source:** Researcher confirmation and [terminology review TA-003](../../research/terminology-review.md#ta-003-rq3-的计量单位与主要分析不一致).
- **Usage notes:** This choice does not establish a result or change the existing cost calculation.

### Changed LOC per million tokens

- **Status:** Confirmed by the researcher on 2026-11-29.
- **Conceptual definition:** A study-specific ratio of changed lines of code to recorded token usage.
- **Operational definition:** [Changed LOC](#changed-loc) divided by recorded input and output tokens combined, expressed per million tokens. The existing [metric definition](../../chapters/ch03-research-methodology/3.2.3-computational-resource-cost-metrics.md) requires synchronization with the confirmed scope.
- **Distinctions / aliases:** Changed LOC is not the same as lines of code generated.
- **Source:** Researcher confirmation and [terminology review TA-003](../../research/terminology-review.md#ta-003-rq3-的计量单位与主要分析不一致).
- **Usage notes:** The ratio describes changed lines relative to token use; it does not by itself establish code quality or productivity.

## Analysis unit

### Jira issue

- **Status:** Confirmed by the researcher on 2026-11-29; any additional eligibility criteria remain pending.
- **Conceptual definition:** The unit used for analysis in this study.
- **Operational definition:** The study covers Jira issues handled during the study by participating developers under the Baseline or Trade-Harness condition that reach `Development Complete` by the end of the study. Issues are not excluded based on task type, including standalone bug fixes or refactoring. Activities completed within an issue remain part of that issue.
- **Distinctions / aliases:** Issue-level eligibility is distinct from the activities performed within an issue. Any additional eligibility criteria remain to be clarified.
- **Usage notes:** If an eligible issue lacks the data required for a metric, omit it from that metric's analysis; it may remain in other analyses for which the required data are available. Confirmed by the researcher on 2026-11-29.
- **Source:** Researcher confirmation and [terminology review TA-004](../../research/terminology-review.md#ta-004-纳入分析的任务范围不一致).

### Task complexity

- **Status:** Confirmed by the researcher on 2026-11-29.
- **Conceptual definition:** A pre-implementation classification of a task's complexity based on its anticipated technical characteristics.
- **Operational definition:** Before assigning the workflow, the lead assesses impact scope, cross-module or system dependencies, and uncertainty. Simple tasks have a clear scope, localized changes, and relatively low dependencies and uncertainty. Medium tasks involve multiple related changes or some dependency handling. Complex tasks involve coordination across multiple modules or systems, or high uncertainty.
- **Distinctions / aliases:** Assessment occurs before workflow assignment; elapsed Jira time is a separate observed measure. Task type alone does not determine complexity.
- **Source:** Researcher confirmation and [terminology review glossary candidates](../../research/terminology-review.md#术语表候选).

## Quality metric

### Defect density

- **Status:** Confirmed by the researcher on 2026-11-29.
- **Conceptual definition:** The number of confirmed related defects relative to changed lines of code.
- **Operational definition:** Calculated per Jira issue as confirmed related defects divided by changed LOC, expressed per 1,000 changed lines. The analysis may also report a separately identified pooled value by group; see the [analysis method](../../chapters/ch03-research-methodology/3.2.5-data-preparation-and-analysis.md). The existing [metric definition](../../chapters/ch03-research-methodology/3.2.2-code-quality-metrics.md) requires synchronization with the confirmed denominator scope.
- **Distinctions / aliases:** [Changed LOC](#changed-loc) is the denominator; criteria for confirmed related defects follow the existing method.
- **Source:** Researcher confirmation and [terminology review glossary candidates](../../research/terminology-review.md#术语表候选).

### Changed LOC

- **Status:** Confirmed by the researcher on 2026-11-29.
- **Conceptual definition:** The number of lines changed in a Jira issue's final code diff.
- **Operational definition:** The sum of added and deleted lines in the final diff for the issue.
- **Distinctions / aliases:** How this clarified scope applies to the previously described production-code metrics remains to be confirmed.
- **Source:** Researcher confirmation and [terminology review glossary candidates](../../research/terminology-review.md#术语表候选).

### Code quality

- **Status:** Provisional, as requested by the researcher on 2026-11-29; subject to later reconsideration.
- **Conceptual definition:** The working name for the study's quality dimension. Its precise conceptual scope remains to be settled.
- **Operational definition:** The dimension is assessed using the study's specified quality measures; see the [quality metrics](../../chapters/ch03-research-methodology/3.2.2-code-quality-metrics.md). These measures do not establish every aspect of quality.
- **Distinctions / aliases:** Use `code quality` as the working term throughout the thesis; the researcher considers `software quality` too broad for the current wording.
- **Source:** Researcher direction and [terminology review TA-005](../../research/terminology-review.md#ta-005-质量指标名称与方法定义不一致).

### End-to-end (E2E) testing pass rate

- **Status:** Confirmed by the researcher on 2026-11-29.
- **Conceptual definition:** The proportion of applicable E2E test cases passed for a Jira issue.
- **Operational definition:** Calculated per Jira issue as the number of applicable test cases passed in the final test report divided by the total number of applicable test cases for that issue. See the [metric definition](../../chapters/ch03-research-methodology/3.2.2-code-quality-metrics.md).
- **Distinctions / aliases:** The canonical name is `end-to-end (E2E) testing pass rate`; the calculation uses the final report.
- **Usage notes:** Interpret the measure as the results recorded in the final report. Its interpretation is limited by test-script correctness and coverage; the study does not assume that false positives occurred.
- **Source:** Researcher confirmation and [terminology review TA-005](../../research/terminology-review.md#ta-005-质量指标名称与方法定义不一致).

### E2E test execution loop and attempts

- **Status:** Confirmed by the researcher on 2026-11-29.
- **Conceptual definition:** The `E2E test execution loop` is the process of executing E2E tests and, when necessary, correcting the test script and retrying. An `E2E test execution attempt` is one test execution within that process.
- **Operational definition:** Count each execution, including the first run and each retry, as one attempt. For example, a limit of three attempts allows one initial run and at most two retries. Business code is not repaired within this process.
- **Distinctions / aliases:** Use `loop` for the overall process and `attempt` when counting executions. The previously proposed `E2E test-script correction loop` does not describe the confirmed counting unit.
- **Source:** Researcher confirmation and [terminology review glossary candidates](../../research/terminology-review.md#术语表候选).
