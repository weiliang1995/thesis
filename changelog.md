# Changelog

## 2026-12-01 — Synchronize chapter filenames and assemble the current draft

The researcher requested an assembly of the latest manuscript after synchronizing changed chapter titles, with a date or version hash in the output filename.

- Renamed 14 active chapter files to match their existing section headings; synchronized the explicit export manifest and navigation links in project documents and saved review reports. Preserved all chapter contents, numbering, citations, and historical review wording.
- Updated the Chapter 2 structure-map labels to match the current manuscript. Retained the configured output-only Chapter 2, Section 2.1, and Section 2.2 headings.
- Constrained the exported Mermaid flowchart to 8 inches high with its aspect ratio preserved after inspection found the previous 30-inch height exceeded a draft page. The source diagram is unchanged; readability still needs a rendered-page check.
- Export filenames include the build date and a short SHA-256 of the ordered manuscript sources, Pandoc configuration, and Lua filter. The build report records the full hash and validation results. No Git version tag or commit is created.

## 2026-11-30 — Introduce ship and distill and plan their method descriptions

The researcher described ship and distill as mechanisms included at each stage of Trade-Harness to support learning, approved their placement across Chapters 1–3, and requested the additions.

- Added brief rationales for learning from execution and reusing experience in Sections 1.2.1 and 1.2.2, including possible time costs and the importance of relevance and correctness.
- Introduced the mechanism names and intended learning role after the Memory and State discussion in Section 2.1.4, separately from cited authors' accounts. No improvement is claimed.
- Recorded the agreed writing locations and outstanding details in the structure map. Added author TODOs in Sections 2.1.4, 3.1.3, and 3.1.4 for definitions, study-version inclusion, execution, storage, reuse, and the corresponding Baseline configuration.

The mechanisms' individual functions and operational details remain pending. No new execution procedure, model update, measurement, empirical result, or claim that Baseline lacks learning or memory was added.

## 2026-11-30 — Clarify the harness comparison in Sections 1.2.1 and 1.2.2

The researcher approved the proposed replacement for paragraphs 2–3 of Section 1.2.2, then clarified that Section 1.2.1 also needed to explain the differences between the harness arrangements, independently of context and memory. These are author-approved, AI-assisted revisions; both sections retain their opening paragraphs and headings.

- Section 1.2.1 now contrasts developer coordination through Claude Code's native harness with Trade-Harness's stages and execution rules. It preserves agent autonomy in both conditions and explains possible reductions in manual redirection alongside the time required for added planning and checks. The Otten citation remains attached to its reported prompting and task difficulties.
- Section 1.2.2 now connects memory retention to context continuity, illustrates how an earlier dependency finding can matter during both implementation and validation, and compares the conditions' arrangements for task state and context transfer. The existing Packer and Liu citations support the information-retention discussion. The quality measures remain defect density and E2E testing pass rate.

The comparison remains between the overall study conditions; no independent effect of a harness mechanism is established or assumed. Study conditions, research questions, and measurements are unchanged.

## 2026-11-30 — Rename delivery efficiency to development efficiency

The researcher renamed the thesis dimension to "development efficiency". Recorded the name in the glossary, synchronized the Chapter 2 export heading and structure map, updated the section-title reference in the candidate literature list, replaced the remaining old label in Section 2.2.3, and corrected capitalization in the edited headings and metric descriptions. Development lead time retains its existing formula, elapsed-day unit, and Jira measurement boundary from `In Progress` to `Development Complete`. File paths and historical records retain their existing names and wording.

## 2026-11-30 — Remove unnecessary modifiers

The researcher asked not to emphasize "project-specific" and noted that repeated modifiers before nouns felt deliberate. Removed that qualifier from harness descriptions, simplified nearby phrases such as "overall configured conditions", and retained the comparison of conditions as a whole where it defines the interpretation. "Project requirements" and "project constraints" retain their original referents without the extra qualifier. Recorded the preference in the thesis writing standards. Citations, measurements, study conditions, and interpretation limits are unchanged.

## 2026-11-30 — Cross-chapter harness, workflow, and study-condition terminology

The researcher approved terminology findings TA-H01–TA-H04 and the related title changes from the conversation. These are author-approved, AI-assisted local revisions across Chapters 1–3.

- Distinguished agent harness mechanisms, the Trade-Harness implementation, the Baseline and Trade-Harness study conditions, and development workflows. Replaced the ambiguous condition label "structured agent orchestration workflow" while retaining workflow terminology for stages, rules, controls, and development activities.
- Recorded development configuration as the study-specific name of the categorical independent variable, with the existing Baseline and Trade-Harness conditions. Synchronized Section 3.1.3, Table 3.2, assignment and analysis descriptions, Figure 3.1's allocation label, and interpretation limits.
- Revised the problem statements, RQ1 and its literature-review restatement, scope descriptions, literature synthesis, and methodology introduction to identify the compared conditions consistently. Completed the unfinished comparison sentence in Section 1.2.
- Renamed Section 1.5.2 to "Definition of the Study Conditions" and Section 2.2.1 to "Workflow Coordination and Delivery Efficiency" without changing file paths.
- Kept the existing Packer and Liu citations with context and memory mechanisms in Section 1.2.2; separated the subsequent statement about validation arrangements from that citation.

The comparison still evaluates the overall configured conditions, including the execution environment. No assignment procedure, condition configuration, outcome definition, numerical result, equation, or cited empirical finding was changed. The specific sandbox isolation boundaries and shared resources remain pending clarification.

## 2026-11-30 — Section 1.1.3 focus on agent harnesses

The researcher approved the proposed revision to focus Section 1.1.3 on harnesses and explain workflow organisation as one aspect of harness design. This is an author-approved, AI-assisted revision.

- Replaced the workflow-centred opening with a definition of an agent harness and an example of environment, progress-record, and testing support across sessions.
- Retained Table 1.1's six functional groups, revised its title and three descriptions, and preserved the qualification that it is not a standard six-layer architecture.
- Added a transition to Trade-Harness and the evaluation of the overall configured condition through development workflows, consistent with the confirmed study conditions.
- Recorded the approved conceptual distinction in the glossary. Added verified Trivedy and Young bibliography entries; Trivedy's 2026a/2026b labels follow the existing Chapter 2 usage.

The research design and measurements are unchanged. Acharya and Xia remain in the bibliography; their citations in this section were replaced to match the revised claims.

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
