# Phase 4 — Experiment

## References

- [4.1 — Docker and isolation](4.1-experimental-environment-setup.md)
- [4.2 — Six-layer architecture and information design](4.2-agent-harness-architecture-and-information-management.md)
- [4.3 — Shared workflow and gates](4.3-experimental-workflow-and-execution.md)
- [4.4 — Common E2E procedure](4.4-e2e-testing-procedure.md)

- [Restructuring index](../README.md)


Status: Four-section structure proposed by the researcher; detailed design review in progress.

## Purpose

Document how the methodology established in [Chapter 3](../03-research-methodology/index.md) is operationalised, especially the combined context management and memory retention intervention. Chapter 4 should describe the actual environment, intervention mechanisms, common workflow and E2E testing procedure, not repeat the literature review or become a general harness architecture manual. Chapter numbering remains subject to supervisor and programme requirements.

## Confirmed structural direction — 4 December 2026

- Start with the treatment environment setup, including the proposed use of Docker to run Claude Code CLI in an isolated environment.
- Do not include a separate main section on general agent harness theory. Open 4.2 with the six-layer architecture comparison table to establish the native, treatment and shared responsibilities, then focus on the information management design.
- Discuss context management and memory retention together in one main section, with detailed internal organisation to be agreed after reviewing the mechanisms.
- Explain the experimental workflow stage by stage, specifying developer and agent activities under both native and treatment conditions.
- Finish with the E2E testing procedure, including developer self-testing rather than QA testing. Preserve both measurement checkpoints agreed in Chapter 3.

## Working structure

| Section | Title | Responsibility |
| --- | --- | --- |
| 4.1 | Experimental Environment Setup | Describe the native environment as the reference, the Docker-based treatment environment and isolation/comparability of the two conditions. |
| 4.2 | Agent Harness Architecture and Information Management Design | Explain the actual combined intervention, its information lifecycle, operational definitions and mechanisms. |
| 4.3 | Experimental Workflow and Execution | Describe how developers and agents execute each common development stage in both conditions, including measurement checkpoints and QA handoff. |
| 4.4 | E2E Testing Procedure | Explain task-specific test cases, domain modelling as applicable, test-code generation, execution, correction and reporting. |

The four-section direction is agreed; English headings and any subsection numbering remain working proposals. No implementation has been verified by this planning note.

## Next review and open questions

- Start with 4.1: confirm actual Docker deployment, native environment, repository and configuration access, persistent state and isolation controls.
- 4.2: broadly agreed system-first structure; review Chapter 2 evidence before selecting the architecture, actual context and memory mechanisms, information sources, boundaries and operational details. Design hook-based information enforcement, storage and retrieval routing (candidate hot KV, cold RAG and common-tool fallback), verify supported events and distinguish information-specific controls from unrelated workflow/quality gates. Decide whether enforcement warrants a separate subsection. Revisit candidate tier names and subsections if the selected design differs.
- 4.3: common workflow skill, validation gates, executable hook enforcement and recovery are agreed; design and verify shared stage prerequisites (including domain modelling), structured output contracts, registered hooks/scripts, handoffs, actions, manual intervention and post-measurement correction rules. Keep treatment-specific information operations separate.
- 4.4: establish domain modelling/test case design, shared test oracle and script validation, test execution/report traceability and QA data collection details.

No manuscript changes, implementation verification or experimental findings are asserted.
