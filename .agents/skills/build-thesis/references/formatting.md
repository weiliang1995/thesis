# Word export configuration

## Runtime

- `pandoc` supplies Markdown parsing, Word generation, and the embedded Lua filter runtime. No standalone Lua installation is needed.
- `rsvg-convert` is needed for the manuscript's SVG figures. The filter creates PNG copies in memory; original figures are preserved.
- `mmdc` (Mermaid CLI) and its working browser runtime are needed for the methodology flowchart. The filter renders a temporary PNG and embeds it at 8 inches high with its aspect ratio preserved so the long flowchart fits a draft page. Check the resulting text size in Word; page fitting alone does not establish readability. Do not pass raw Mermaid source into a formal document as a substitute for the figure.
- `sh`, `awk`, `find`, `grep`, `mktemp`, and `unzip` are used by the build helper. These are normally available on macOS/Linux.

The helper reports missing commands and does not install software. On a Homebrew-equipped Mac, Pandoc and librsvg can be installed with `brew install pandoc librsvg`. Mermaid CLI is distributed as `@mermaid-js/mermaid-cli`; follow its official installation instructions, including browser setup. Obtain any required installation approval before installing.

## Source order and structural headings

`thesis-files.txt` lists each source once, one repository-relative path per line. Blank lines and lines beginning with `#` are ignored. Files are passed as quoted CLI arguments; the manifest is never evaluated as shell code. Add new active sections deliberately. The build fails if an active chapter Markdown file is absent from the manifest.

`thesis-docx.yaml` holds Pandoc options. Existing heading text and manual numbers are retained. A heading beginning `3.2.4` becomes Word Heading 3. Do not enable Pandoc's automatic section numbering on top of manual numbers.

Chapter 2 currently lacks standalone parent headings for Chapter 2, Section 2.1, and Section 2.2. The configuration explicitly supplies structural headings based on the project map, without adding prose. Section 2.2's label remains a working title. A missing unconfigured parent heading is an error. Section 2.1.5 is in the working outline but has no source; it is not invented. Existing Section 2.4 wording is retained even where the working outline uses a shorter label.

## Word template

Store the actual style reference at `.agents/skills/build-thesis/assets/reference.docx`. Readable institutional rules belong in this `references/` directory; the Word file belongs in `assets/`.

No institutional template is currently supplied. Without that file the build uses Pandoc's default Word styles and reports the limitation. To create a neutral starting reference after Pandoc is installed, run from the repository root:

```sh
mkdir -p .agents/skills/build-thesis/assets
pandoc --print-default-data-file reference.docx > .agents/skills/build-thesis/assets/reference.docx
```

Only create a new reference if no existing one will be overwritten. Adjust its styles in Word according to the school's actual rules. A generic reference is not proof of compliance.

Pandoc uses reference DOCX styles and document properties; its body content is ignored. A supplied university template containing a cover, declarations, or approval pages therefore needs separate inspection and assembly. Add author-approved preliminary text to `front-matter.md` and list it first in the manifest. Special preliminary-page layout, Roman/Arabic page-number sections, and lists of figures/tables require configuration and verification once the institutional requirements are available; they are not implemented by the initial draft exporter.

## Author inputs still needed

1. The current institutional thesis guide and preferably its native Word template: margins, paper size, fonts, spacing, heading/caption styles, pagination, bibliography layout, and required preliminary pages.
2. Approved current title, author/student details, institution/programme, supervisor details, submission date, abstract(s), keywords, and any required declarations/approval/acknowledgement text. Only historical front matter is present; do not reuse its superseded abstract automatically.
3. The intended deliverable scope: current Chapters 1–3 draft or full final thesis. No active results, discussion, or conclusion chapters are supplied. Historical results are excluded.
4. Confirmation of the working Chapter 2 parent labels, and Section 2.1.5 if it is retained in the final outline. Existing inline `REVIEW TODO` notes remain unresolved author-review tasks; omission from Word is not resolution.

## Validation limits

`--check` validates the manifest and reports dependencies, pending author materials, and review notes. An actual build fails on Pandoc warnings, missing images, missing/unrenderable diagrams, duplicate heading numbers/identifiers, or missing parent headings. It checks that the output ZIP contains Word document XML and media. It does not establish academic correctness, citation completeness, or page-layout compliance.

The generated table of contents is a Word field. Update it in Word (or a verified compatible office renderer) to populate accurate page numbers, then inspect the final pagination. Equation and table fidelity must also be checked against the approved manuscript or original Word material before submission.

Primary technical references: [Pandoc reference documents](https://pandoc.org/MANUAL.html#option--reference-doc), [Pandoc Lua filters](https://pandoc.org/lua-filters.html), [Mermaid CLI](https://github.com/mermaid-js/mermaid-cli), [librsvg rsvg-convert](https://github.com/GNOME/librsvg/blob/main/rsvg-convert.rst).
