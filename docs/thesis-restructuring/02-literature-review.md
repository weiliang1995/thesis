# Phase 2 — Literature Review

Status: In discussion

## Purpose

Align Chapter 2 with the [research foundation](00-research-foundation.md), [Chapter 1 plan](01-introduction.md), and [research gap investigation](research-gap-investigation.md). Review the literature chapter subsection by subsection before rewriting. Use British English and follow the [thesis-wide writing requirements](README.md).

## Confirmed decisions

- Lead with the concepts most directly relevant to the research. Avoid a lengthy progression from LLM fundamentals through prompt engineering and context engineering before introducing the agent harness.
- Adopt a top-down structure for Section 2.1: explain the agent harness first, then discuss prompt and context engineering in relation to it, and finally explain the relevant coding agent execution mechanisms.
- Keep the technical foundation proportionate to the focal research mechanisms. Do not frame the study as an evaluation of agent harness engineering as a whole.
- Preserve useful existing literature and evidence; revise or remove material no longer relevant to the narrowed scope. Do not modify the manuscript during planning.

## 2.1 Agent Harness Engineering — subsection structure agreed, 3 December 2026

| Section | Working title | Purpose |
| --- | --- | --- |
| 2.1.1 | Agent Harness | Introduce the harness directly, its role, architecture and representative engineering practices; locate context management and memory retention within it. |
| 2.1.2 | Prompt and Context Engineering | Explain the roles of instructions and information within the harness, why the existence of a harness alone does not ensure suitable task instructions or context, and the relationships among these engineering concerns. |
| 2.1.3 | Coding Agent Execution Model | Explain the relevant model and agent execution mechanisms behind these concerns and transition to the two focal mechanisms. |

Avoid presenting these engineering approaches as mutually exclusive or as a hierarchy of guaranteed improvements. Do not repeat Chapter 1's introductory definitions at length. Replace the extended email example with concise development examples where useful. Detailed paragraph plans and visuals remain subject to subsection review.

## Remaining chapter structure — provisional

Review each section sequentially. Context management, memory retention, code quality evaluation and literature synthesis are candidate subsequent sections; exact structure and subsection titles are not yet agreed. Delivery efficiency and token consumption are no longer primary research outcomes.

## Evidence required

Use existing Chapter 2 sources and the [candidate reference index](research-gap-references.md). Verify original publications, versions, claims, metrics and applicability before drafting. Distinguish engineering reports from peer-reviewed empirical studies.

## Open questions

- Confirm the paragraph-level structure and visual plan for 2.1.1.
- Confirm the remaining subsections and their content boundaries sequentially.
