---
name: build-thesis
description: Assemble this repository's active Markdown manuscript into a Word draft using Pandoc CLI, an explicit file manifest, and optional institutional Word styles. Use for thesis export and document assembly, rather than prose revision or research review.
---

# Build Thesis

Read the [project map](../../../AGENTS.md), [thesis standards](../../docs/thesis.md), [structure map](../../docs/architecture.md), and [glossary](../../docs/glossary.md). Preserve the source wording, citations, measurements, and research decisions. Exporting does not authorize filling missing sections or incorporating historical results.

## Build

1. Read [formatting.md](references/formatting.md) for template handling, dependencies, and known submission gaps. Inspect `thesis-files.txt` and `thesis-docx.yaml` at the repository root. The manifest alone determines file order; do not recursively concatenate Markdown or include research notes, candidate literature, or deprecated material.
2. Run `sh .agents/skills/build-thesis/scripts/build-thesis.sh --check`. Resolve missing listed files, omitted active files, and conversion dependencies. Missing author materials can be reported while continuing a clearly identified draft export.
3. Run `sh .agents/skills/build-thesis/scripts/build-thesis.sh`. It writes `build/thesis-draft.docx` and `build/thesis-draft.report.txt`. Use `--output path/to/name.docx` for another destination. The runtime uses Shell, Pandoc, and its embedded Lua; Python and a virtual environment are unnecessary.
4. Inspect the build report and Word contents. Check source order, real Word heading styles, equations, image presence, Mermaid rendering, tables, references, and the table of contents. If a document renderer or Word is available, inspect rendered pages, especially table overflow, page breaks, and captions. Otherwise state that page layout has not been visually checked.

The Lua filter changes output structure only: numbered headings map to Word heading levels, explicitly configured missing parent headings are inserted, chapter-level headings start new pages, comments are omitted, SVGs are rasterized, and Mermaid code becomes an image. It does not edit the manuscript or renumber citations. Keep manually written author–year citations and `references/references.md`; do not run citation processing until a separately approved structured bibliography exists.

Report the output paths, checks actually performed, and remaining author inputs. Call the result a draft until institutional formatting, preliminary pages, current content, and rendered layout are checked. Do not commit or publish it without a request.
