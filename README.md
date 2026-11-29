# Trade-Harness Thesis

This repository contains a section-by-section Markdown migration of the original 28-page project proposal. The imported baseline preserves the original thesis argument and structure. Academic revisions are proposed and reviewed in separate branches and pull requests.

## Manuscript version and status

| Field | Status |
| --- | --- |
| Current merged manuscript baseline | **v0.1.0 — Original proposal migration** |
| Working milestone | **v0.2.0 — Chapter 1 alignment (in progress)** |
| Review | [PR #1 — Chapter 1 Structural Revision](https://github.com/weiliang1995/thesis/pull/1) |
| Publication status | Draft; **not a final submission** |

The version here tracks the **thesis manuscript**, not a release of the Trade-Harness framework.

### Version notes

- `v0.1.0` names the imported proposal baseline; it is a version label, **not a claim that a Git tag has been created**.
- `v0.2.0` is reserved for the completed Chapter 1 structural revision. Subsequent milestones can cover the literature/related work, methodology, results, and final review.
- See the [thesis standards](.agents/docs/thesis.md#version-management) for milestone approval and tagging.

## Repository layout

See the [thesis structure](.agents/docs/architecture.md) for chapter locations, manuscript numbering and literature materials. [AGENTS.md](AGENTS.md) indexes standards, research records and skills.

## Word draft export

Use [build-thesis](.agents/skills/build-thesis/SKILL.md) to assemble the active manuscript with Pandoc CLI. Python and a virtual environment are not required.

```sh
sh .agents/skills/build-thesis/scripts/build-thesis.sh --check
sh .agents/skills/build-thesis/scripts/build-thesis.sh
```

The explicit order is in [thesis-files.txt](thesis-files.txt); Word options are in [thesis-docx.yaml](thesis-docx.yaml). Output goes to `build/thesis-draft.docx`, with a companion build report. See the skill's [formatting and pending materials](.agents/skills/build-thesis/references/formatting.md) before treating an export as submission-ready.
