# Changelog

## 2026-11-29 — Approved Chapter 2 writing refinements

The researcher approved suggestions 3, 4, 5, 6, 7, and 9 from the academic-writing-refinement review of Chapter 2 in this conversation ("approve 3,4,5,6,7,9"). These are author-approved, AI-assisted local revisions.

- **3 — Section 2.2.1:** Replaced "neither measures" with "these studies do not measure" because the paragraph discusses three studies.
- **4 — Section 2.2.2:** Qualified the synthesis of completion-time findings to retain the uncertainty in the preferred adjusted estimate from Paradis et al. (2025).
- **5 — Section 2.2.1:** Framed the comparison in terms of the Baseline and Trade-Harness conditions, consistent with the confirmed overall-condition comparison.
- **6 — Sections 2.2.1, 2.2.3, and 2.4.3:** Standardised "development lead time" to match RQ1 and the defined measurement boundary.
- **7 — Sections 2.3.1 and 2.3.3:** Used the confirmed E2E metric name and specified applicable cases in each Jira issue's final test report.
- **9 — Section 2.4.3:** Used the formal name "LLM token cost per resolved issue" with the existing gateway-charge description.

The confirmed definitions, numerical results, research design, and existing citation associations were preserved. Other suggestions and citation checks remain unapplied; no rejection is inferred from their omission from the approval.

## 2026-11-29 — Chapter 3 numbering and CLI Word export

The researcher requested correction of the methodology numbering and a reusable Word-export skill, then directed the implementation toward CLI tools without a Python virtual environment.

- Renamed all 21 active methodology files from 4.x to 3.x; updated headings, internal section references, and table/figure labels. Model identifiers such as Claude Sonnet 4.6 and all research measurements remain unchanged.
- Updated links in project documents and research reports. Historical review numbering and quotations remain as reviewed, with navigation notes explaining the current paths. Deprecated manuscript files were preserved.
- Added the build-thesis skill, an explicit source manifest, Pandoc defaults, and Shell/Lua assembly helpers. Missing Chapter 2 parent headings are inserted only in the export from configured structural labels.
- Documented the missing institutional template, preliminary pages, final-thesis content/scope, and renderer dependencies. A generic draft export does not establish submission compliance.

## 2026-11-29 — First CLI DOCX assembly trial

The researcher requested a trial assembly using default formatting. Installed Pandoc and librsvg through Homebrew and staged Mermaid CLI in a temporary directory, using the existing Chrome for rendering. Corrected the Pandoc defaults key from `lua-filters` to `filters` after the actual CLI rejected the former.

Generated `build/thesis-draft.docx` with the current Chapters 1–3 and bibliography. Round-trip checks found all 8 tables, 26 math nodes, 4 embedded figures, the original headings in order, and 478 checked non-math text passages. Hashes confirmed that all 53 source files were unchanged by assembly. Institutional formatting and rendered-page pagination were outside this trial. Generated outputs are ignored by Git.
