# Phase 0 — Research Foundation

Status: In discussion

## Purpose

Agree on the research boundary and core terminology before reviewing individual chapters.

## Confirmed decisions

Based on the researcher's account of the supervisor discussion on 2 December 2026:

- Narrow the scope of agent harness engineering to context management and memory retention.
- Evaluate code quality using E2E test pass rate and defect density.
- Remove delivery efficiency and token consumption from the primary research outcomes.
- Prioritize central research arguments before secondary technical background.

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
| Engineering approach | Agent harness engineering |
| Research focus | Context management and memory retention |
| Evaluation focus | Code quality |
| Measurements | E2E test pass rate and defect density |

A two-condition comparison can evaluate the combined treatment, but cannot isolate the independent effects of its two mechanisms. Final claims must match the actual design.

## Proposed direction

| Element | Working position | Status |
| --- | --- | --- |
| Research domain | Coding agent | Working terminology |
| Engineering approach | Agent harness engineering | Confirmed role |
| Research focus | Context management and memory retention | Confirmed scope |
| Outcome measures | E2E test pass rate and defect density | Confirmed measures; operational definitions pending |
| Research design | Quasi-experimental | Retained provisionally |
| Baseline | Native Claude Code CLI | Retained provisionally |
| Experimental condition | Agent harness built on Claude Code CLI | Technical boundary pending |
| Analysis dimension | Task complexity | Pending review |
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

1. How should context management and memory retention be defined and distinguished operationally?
2. How should the treatment configuration isolate the two focal mechanisms, and which other mechanisms must be held constant?
3. Are the two mechanisms evaluated jointly or independently? A two-condition comparison alone cannot identify their separate effects.
4. How should the baseline and experimental environments be isolated while keeping other conditions comparable?
5. What title, problem statement, objectives and research questions best match the actual design?
6. Should task complexity remain a stratification or analysis dimension, and what is the final participant sample?
7. How should both outcome measures be operationalized and analyzed?
8. Does the supervisor intend Chapter 4 to cover experimental implementation and execution separately from methodology and results? Confirm programme requirements.

No final decisions on these open questions are implied by this record. No manuscript changes or experimental findings are asserted here.
