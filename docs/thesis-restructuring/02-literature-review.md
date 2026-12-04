# Phase 2 — Literature Review

Status: Structure and narrative aligned; evidence, final visuals and cross-chapter verification pending

## Purpose

Align Chapter 2 with the [research foundation](00-research-foundation.md), [Chapter 1 plan](01-introduction.md), and [research gap investigation](research-gap-investigation.md). Review the literature chapter subsection by subsection before rewriting. Use British English and follow the [thesis-wide writing requirements](README.md).

## Confirmed decisions

- Lead with the concepts most directly relevant to the research. Avoid a lengthy progression from LLM fundamentals through prompt engineering and context engineering before introducing the agent harness.
- Adopt a top-down structure for Section 2.1: explain the agent harness first, then discuss prompt and context engineering in relation to it, and finally examine information management mechanisms and their relationship to the two focal research mechanisms.
- Keep the technical foundation proportionate to the focal research mechanisms. Do not frame the study as an evaluation of agent harness engineering as a whole.
- Preserve useful existing literature and evidence; revise or remove material no longer relevant to the narrowed scope. Do not modify the manuscript during planning.

## 2.1 Agent Harness Engineering — subsection structure agreed, 3 December 2026

| Section | Working title | Purpose |
| --- | --- | --- |
| 2.1.1 | Agent Harness | Introduce the harness directly, its role, architecture, runtime interaction mechanism and representative engineering practices; locate context management and memory retention within it. |
| 2.1.2 | Prompt and Context Engineering | Explain why additional harness engineering may be warranted beyond prompt design and context provision within a native harness; review their roles, evidence, limitations and relationships without presuming superiority. |
| 2.1.3 | Information Management Mechanisms in Coding Agents | Address the supervisor's questions through native retrieval, instruction-based guidance, enforcement and information utilisation; synthesise these mechanisms using an information lifecycle and establish the relationship between context management and memory retention. |

Avoid presenting these engineering approaches as mutually exclusive or as a hierarchy of guaranteed improvements. Do not repeat Chapter 1's introductory definitions at length. Replace the extended email example with concise development examples where useful. Detailed paragraph plans and visuals remain subject to subsection review.

### 2.1.1 Agent Harness — paragraph and visual plan agreed, 3 December 2026

| Paragraph | Focus | Content direction |
| --- | --- | --- |
| P1 | Definition and role | Open directly with the agent harness and its relationship to the LLM and coding agent. Explain that Claude Code already provides a native harness and that its execution environment can be configured or extended. Introduce the conceptual relationship figure. |
| P2 | Representative runtime interaction | Immediately after the static environment figure, introduce the sequence diagram using the illustrative task "Fix the login issue". Explain repeated model calls, tool execution, observations and context/state updates as the working mechanism of the same harness environment. |
| P3–P4 | Existing engineering practices | Synthesise the representative accounts of Mitchell Hashimoto, Anthropic, OpenAI and LangChain, comparing design concerns, mechanisms, reported evidence and limitations. Distinguish engineering reports from peer-reviewed research and verify claims against original sources. |
| P5–P6 | Harness architecture | Present the six-layer framework used in the existing Trade-Harness design: Information Boundary; Tool System; Execution Orchestration; Memory and State; Evaluation and Observability; Constraints, Validation and Recovery. Briefly explain each layer, with greater emphasis on Information Boundary and Memory and State and their relationship to context management and memory retention. These mechanisms may span layers. |
| P7 | Remaining engineering challenges | Explain why the presence of a harness does not ensure that instructions are appropriate, relevant information is available or information is retained. Transition to prompt and context engineering without implying that the engineering approaches are mutually exclusive. |

Keep this subsection concise and literature-led. The six-layer framework is the project's conceptual design, not a universally accepted taxonomy; verify its provenance and clearly label its status. Do not present the actual treatment implementation here; reserve implementation details for the experiment chapter. Neither the architecture nor the reported practices establish that the treatment improves code quality.

#### Required figures and table

| Placement | Type | Content and purpose |
| --- | --- | --- |
| P1 | Figure | **Conceptual relationship between a coding agent, its harness and the LLM.** Static environment diagram: show the harness as an enclosing execution environment around the LLM, with representative functional components. Do not use arrows, workflow lines or a middleware-style pipeline. |
| P2 | Figure | **Representative execution sequence of a coding agent within an agent harness.** Place immediately after the static architecture explanation in 2.1.1; show the iterative model–tool interaction and context/state updates. |
| P3–P4 | Table | **Representative agent harness engineering practices.** Compare source, engineering focus, mechanisms, reported evidence and limitations. Populate with verified original-source evidence. |
| P5–P6 | Figure | **Six-layer agent harness architecture.** Display all six named layers and highlight the primary relationships of context management to Information Boundary and memory retention to Memory and State. Avoid implying an exclusive one-to-one mapping or a sequential execution pipeline. Identify the framework's provenance and retain concise explanatory prose. |

All three figures and the comparison table are required in 2.1.1. Place the conceptual environment diagram and sequence diagram together so that the reader can understand the composition and working mechanism of the same system without waiting for another subsection. The six-layer architecture diagram subsequently explains functional responsibilities. Use a consistent conceptual representation with Chapter 1 and avoid duplicating lengthy explanations. Figure numbering, source attribution and final drawings are pending the writing phase.

#### Confirmed visual design decision — static environment versus runtime interaction (3 December 2026)

The researcher explicitly rejected depicting the agent harness as a single middleware node between the user and LLM. Separate the static architecture from the dynamic interaction sequence. The two diagrams must have distinct explanatory roles and be consistent with each other; retain the previously agreed six-layer architecture figure as well.

**Figure A — Conceptual relationship between the coding agent, agent harness and LLM (2.1.1).**

- Use an enclosing environment representation rather than a linear pipeline or side-by-side independent modules. The coding agent comprises the LLM and its harness; depict the LLM centrally, surrounded by the harness's representative capabilities, with a clear system boundary.
- Include context/instructions, memory/state, tools or tool interfaces, execution control and validation as representative capabilities. Keep detailed functional decomposition for the separate six-layer architecture figure.
- Do not draw interaction arrows or workflow lines in this figure. Its sole purpose is to explain composition and logical boundaries. The enclosing representation does not imply physical co-location or local model deployment.
- Distinguish the LLM from harness code, storage and execution capabilities. Only relevant instructions, selected context, tool specifications and retrieved information may enter the model input; the actual execution logic, tools, permission checks and persistence services are not themselves inserted into the prompt.
- Ground the conceptual representation in the broad model-plus-harness framing discussed in Vivek Trivedy's [The Anatomy of an Agent Harness](https://www.langchain.com/blog/the-anatomy-of-an-agent-harness). Verify the source and attribution before finalising the figure. Do not represent the illustration as the exact internal architecture of Claude Code.

**Figure B — Representative execution sequence of a coding agent within an agent harness (2.1.1, immediately following Figure A).**

- Use a UML-style sequence diagram, not a static architecture diagram or a fixed linear flowchart. Time progresses downwards, with a loop fragment for repeated model/tool interaction and an alternative or exit fragment for task completion.
- Participants: User, Agent Harness (runtime/orchestration), LLM, and Tools/Development Environment. Memory Store may be represented by a separate lifeline if this improves clarity, otherwise show persistence and retrieval as harness operations.
- The harness lifeline represents runtime coordination within the environment depicted in Figure A, not an independent middleware architectural layer. Its system boundaries must be compatible with Figure A.
- Use the illustrative coding task "Fix the login issue". Begin with the user's task and the construction of an initial model request using applicable instructions, available tool definitions, relevant context and prior state where applicable.
- Illustrate repeated interactions: the model requests an action; the harness handles the request and executes an appropriate tool; the tool returns observations; the harness updates or reconstructs the model input and relevant state; the model receives a new request. Include representative actions such as searching the codebase, reading authentication-related source files, inspecting error logs, identifying affected code paths, modifying code and running regression tests.
- Indicate where context management selects, organises and supplies information to successive calls, and where memory retention preserves and retrieves relevant task findings, decisions or validation state when applicable. Do not imply that all retained information is loaded on every call or that all observations are persisted.
- End with a final response after completion, or show further iteration if necessary. The example is illustrative: neither the order of investigation actions nor the iteration count is prescribed, and the model may request no tool, one tool or multiple tools per response.
- Use [Unrolling the Codex agent loop](https://openai.com/index/unrolling-the-codex-agent-loop/) as a candidate source for the model/tool feedback cycle and verify it before drafting. Use the example to explain generic execution, not to assert Claude Code-specific internals. Acknowledge implementation-dependent details.
- Proposed caption: "Illustrative execution sequence of a coding agent within an agent harness. The exact sequence and number of iterations may vary by implementation and task."

Illustrative interaction specification for the later drawing phase (not a verified trace or a required algorithm):

```mermaid
sequenceDiagram
    participant U as User
    participant H as Harness runtime
    participant M as LLM
    participant T as Tools / Development Environment
    U->>H: Fix the login issue
    H->>H: Assemble initial context and available tool definitions
    H->>M: Model request
    loop While further action is required
        M-->>H: Tool request (e.g. search, read, edit, test)
        H->>T: Execute permitted action
        T-->>H: Observations and results
        H->>H: Select relevant context and retain state where applicable
        H->>M: Updated model request
    end
    M-->>H: Final response
    H-->>U: Return result
```

Treat all figure titles and numbers as provisional. The researcher confirmed that both the static environment diagram and the dynamic sequence diagram belong together in 2.1.1. This supersedes the earlier provisional placement in 2.1.3. Section 2.1.3 should refer back to these figures where needed to explain retrieval behaviour; it must not repeat the runtime walkthrough. Do not omit the six-layer architecture figure or the representative practices comparison table. The figure plan is agreed; production drawings and manuscript changes are deferred until the writing phase. Paragraph numbering is a planning guide, not a rigid manuscript requirement; keep the runtime explanation concise.

### 2.1.2 Prompt and Context Engineering — narrative and paragraph plan agreed in principle, 3 December 2026

The central argument is why additional harness engineering may be warranted when developers can already formulate prompts and supply context within a native agent harness. After explaining what a harness is and how it works in 2.1.1, ask whether task instructions alone, or instructions together with relevant context, can address the practical development requirements. Do not simply reuse the previous chronological introduction to prompt and context engineering.

| Paragraph | Focus | Content direction |
| --- | --- | --- |
| P1 | Rationale for additional harness engineering | Refer to the execution sequence in 2.1.1. Ask whether better instructions or additional context within the existing native harness may suffice; do not confuse the existence of a harness with the rationale for extending it. |
| P2–P3 | Prompt engineering and limitations | Briefly define the approach, review representative methods and empirical findings, and explain the distinction between clear instructions and the availability of relevant task information. Use the same illustrative login issue rather than introducing an unrelated example. |
| P4–P5 | Context engineering and limitations | Review information provision, relevance, completeness, organisation and dynamic changes during execution, using representative literature and evidence. Distinguish static context provision from runtime information management without treating all context engineering as static. Leave detailed empirical studies of context management and memory retention for Section 2.3, organised jointly by lifecycle function. |
| P6 | Rationale for harness engineering | Synthesise the relationship: prompt and context engineering remain important, and harness engineering can integrate these concerns with execution, tools, state and feedback. Do not assume that additional mechanisms are universally necessary or superior, or that they improve code quality before evaluation. |

#### Planned table and figure

Use a comparison table covering primary concern, representative approaches, reported benefits, limitations and relationship to coding agent execution for prompt engineering, context engineering and harness engineering. Populate evidence from verified sources. Refer back to the sequence diagram in 2.1.1. A supplementary conceptual diagram may be considered only if it adds explanatory value beyond the existing diagrams and table; avoid a linear hierarchy implying that one approach replaces another. Final visual and source details remain pending the drafting review.

Transition to the information management mechanisms in 2.1.3, without repeating the agent execution sequence.

### Design rationale questions raised by the supervisor — open, 3 December 2026

The researcher reported three related challenges: evidence that the native harness has limitations; evidence supporting a structured knowledge index as a possible response; and how adherence to the supplied references can be established. Distinguish information availability, actual retrieval/adherence, utilisation and downstream code quality. Do not claim the treatment is effective before evaluation. A map/index is guidance unless a verified external mechanism enforces retrieval or loading; even enforcement of loading does not establish correct model utilisation. Inspect actual treatment implementation and available traces before making claims. The study measures E2E test pass rate and defect density, not retrieval efficiency, context utilisation or reference adherence; any direct mechanism check must be separately justified and supported by actual evidence, not silently introduced as another research outcome.

Candidate evidence for further review:
- Liu et al. (2024), [Lost in the Middle](https://aclanthology.org/2024.tacl-1.9/): position-dependent use of long input contexts; not direct evidence about the production Claude Code setting.
- Shi et al. (2023), [Large Language Models Can Be Easily Distracted by Irrelevant Context](https://proceedings.mlr.press/v202/shi23a.html): distractor effects in reasoning tasks; general rationale, not proof of the treatment.
- [Claude Code memory documentation](https://code.claude.com/docs/en/memory): instruction files provide guidance rather than enforced configuration; check the version and features actually used in the study.
- [OpenAI harness engineering](https://openai.com/index/harness-engineering/): structured knowledge entry point and progressive disclosure as an engineering precedent, not controlled evidence of the proposed treatment's effectiveness.
- Gloaguen et al. (2026), [Evaluating AGENTS.md, v3](https://arxiv.org/html/2602.11988v3), particularly Sections 4.2–4.3 and Figure 4: generally followed instructions do not establish improved task resolution or faster relevant-file discovery; repository overviews did not meaningfully improve the relevant-file discovery proxy in the evaluated settings. Preserve this counterevidence and distinguish the actual treatment from a static overview only if implementation evidence warrants it.

The researcher subsequently proposed the retrieval-focused narrative below for 2.1.3. Avoid unrelated model architecture or repeated runtime exposition.

### 2.1.3 Information Management Mechanisms in Coding Agents — narrative agreed, 3 December 2026

The researcher confirmed that this subsection directly addresses the supervisor's questions about the limitations of native information retrieval, the rationale for structured reference guidance, and whether agents actually follow and use the supplied references. Build an evidence-led argument rather than repeating the agent loop or introducing unrelated LLM internals.

| Paragraph | Focus | Content direction |
| --- | --- | --- |
| P1 | Native information retrieval | Explain how an existing coding agent discovers information without additional project-specific indexing or guidance: for example, agent-directed keyword search (grep), file discovery, source inspection and log reading. Do not equate the absence of added guidance with the absence of a native harness or claim that native retrieval is always unguided. Verify the tools and behaviour of the relevant agent version. |
| P2 | Instruction-based guidance | Explain provider recommendations for repository instruction files (CLAUDE.md, AGENTS.md where supported), reference pointers and concise project-specific knowledge. Use Anthropic's distinction between contextual guidance and enforced configuration. Check support and loading behaviour for the version used in the study; distinguish Anthropic's recommendations from those of other providers. |
| P3–P4 | Guidance: evidence and non-adherence | First establish empirical evidence that instruction files can influence agent behaviour, then examine evidence of incomplete adherence and the circumstances or instruction categories associated with lower compliance. Briefly note directly observed outcomes only where needed to interpret a study; reserve detailed consequences for code quality for Section 2.2. Distinguish not following a reference, following incorrect or redundant guidance, failing to locate relevant files, and following guidance without a downstream benefit. Do not infer causation or concrete defects from adherence measurements alone. |
| P5 | Enforcement | Review existing work on externally controlled retrieval, context loading, tool restrictions and execution gates where relevant to information retrieval. Explain the intervention, measured outcomes, findings and limitations. Distinguish deterministic execution/loading from model-directed retrieval and from natural-language prohibitions. A prescribed retrieval procedure is not proof of accurate retrieval, and a loaded file is not proof of correct utilisation. |
| P6 | Utilisation | Review empirical work on whether supplied information is correctly used, including relevance, distractors and long-context limitations. Explain how existing work measures utilisation or downstream performance, and its limitations. Distinguish direct utilisation evidence from indirect task outcomes; do not claim that our study measures utilisation. |
| P7 | Information persistence and continuity | Provide a proportionate but explicit account of memory retention: what information is preserved for subsequent use, native retention and context-compaction mechanisms where relevant, and the observed limitations of retention, persistence, recovery and consistency. Distinguish pre-existing knowledge sources from retained task information, and information loss from failure to retrieve or use information that remains available. Explain continuity within a task across iterations, development stages and sessions; distinguish cross-task learning as a separate possible scope, not an assumed treatment capability. Keep the detailed empirical designs and results in 2.3.3 and downstream code quality consequences in 2.2.1. |
| P8 | Synthesis and transition | Summarise evidence across guidance, enforcement, utilisation and information continuity; introduce the information lifecycle and explicitly distinguish context management from memory retention by functional responsibility and temporal scope, including overlap. Leave treatment efficacy open. Transition to the consequences in 2.2. |

Guidance, enforcement and utilisation are analytical perspectives, not a universally recognised taxonomy or a mandatory progression. Guidance and enforcement concern how behaviour or information availability can be influenced or controlled; utilisation concerns how the model uses the information. Do not imply all treatment mechanisms are enforced before inspecting the actual implementation. Keep this section focused on the foundation of the design rationale; detailed context management approaches and memory retention remain for later sections.

#### Candidate evidence and verification notes

- [Claude Code documentation: How Claude remembers your project](https://code.claude.com/docs/en/memory), especially "Write effective instructions": CLAUDE.md is context rather than enforced configuration; long or conflicting instructions may reduce reliable adherence. Provider documentation is not independent empirical evidence. Verify the historical version/configuration actually used.
- Gloaguen et al. (2026), [Evaluating AGENTS.md, v3](https://arxiv.org/html/2602.11988v3), Sections 4.2–4.3 and Figures 4–5: tool-use recommendations influence observed behaviour, but context files did not significantly improve resolution rates and did not meaningfully reduce the relevant-file discovery proxy in the evaluated settings. Appendix B reports a different pattern when other documentation is removed. Use balanced findings; adherence is not equivalent to utility.
- Voria et al. (2026), [Do They Do as They Are Told? Investigating Coding Agents' Adherence to Explicit Instructions in Context Files](https://arxiv.org/html/2611.13709v1), preprint, Section 4.3: across 2,053 evaluated instructions, mean per-instruction compliance was 59.8%; 54.4% were followed in all observed applicable commits and 37.3% in none. Testing instructions showed lower compliance than implementation-detail instructions, including sensitivity analysis; the development-process gap was not robust to stricter applicability thresholds. Many instructions have few applicable commits, and commit-level observable compliance does not measure reference-reading behaviour or directly establish defects. Verify methodology and publication status before citing.
- [Claude Code hooks guide](https://code.claude.com/docs/en/hooks-guide): event-driven programmatic execution and rule enforcement are implementation examples, not independent evidence of effectiveness. Verify relevant version and applicability.
- Xia et al. (2025), [Demystifying LLM-based Software Engineering Agents](https://conf.researchr.org/details/fse-2025/fse-2025-research-papers/85/Demystifying-LLM-based-Software-Engineering-Agents): Agentless is a candidate study of externally structured localisation, repair and validation. It does not establish enforced adherence to reference files or isolate the effect of retrieval alone.
- Zhang et al. (2023), [RepoCoder](https://aclanthology.org/2023.emnlp-main.151/): candidate empirical work on programmatically organised iterative retrieval and generation in repository-level completion. Distinguish completion from autonomous task execution.
- Retain Liu et al. (2024) and Shi et al. (2023) from the supervisor-question record for utilisation; seek direct coding-agent evidence and relevant enforcement studies. Do not treat generic retrieval benchmarks as evidence of strict instruction enforcement.
- Candidate sources for persistence and continuity: Anthropic, [Effective context engineering for AI agents](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents) (compaction and structured note-taking); [Effective harnesses for long-running agents](https://www.anthropic.com/research/effective-harnesses-for-long-running-agents) (progress files and Git state for continuation across sessions); [The components of agent memory](https://www.anthropic.com/research/components-of-agent-memory) (memory writing, maintenance, retrieval and injection, including negative or limited outcomes; its definition specifically excludes compaction and is cross-session). Use as provider engineering evidence with explicit setting and scope limitations, not as proof of the present treatment or the historical native Claude Code configuration. Use Lewis et al. (2020), [Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks](https://arxiv.org/abs/2005.11401), to distinguish RAG and the literature's non-parametric memory terminology from the present retention-focused definition. Seek independent empirical evidence as needed.

#### Planned visuals (proposed, to confirm)

- Figure near P1–P2: contrast agent-directed repository exploration with index-guided retrieval, showing that the model may choose to follow or bypass a pointer. Do not portray either as the actual trace of a study condition.
- Table near P3–P6: representative empirical studies by analytical perspective (guidance, enforcement, utilisation), mechanism, measured outcome, finding and limitation. Include adverse and null findings. Consider a small chart of verified instruction adherence results if it adds interpretive value; preserve denominators and measurement caveats.
- Include the agreed Information Lifecycle figure near the end of the subsection. It serves a distinct purpose from the earlier guidance/retrieval comparison and provides the organising framework for Section 2.3. Avoid depicting guidance → enforcement → utilisation as guaranteed improvements.

The researcher confirmed the original retrieval-focused narrative and subsequently broadened the title to Information Management Mechanisms in Coding Agents, with a further explicit boundary: Section 2.1.3 focuses on observed phenomena and mechanisms (retrieval, adherence, enforcement and utilisation). Do not develop the downstream code quality consequences in this subsection; reserve those for Section 2.2. Retain empirical outcomes only as necessary to interpret mechanism-level studies, and cross-refer rather than duplicate evidence. The proposed visuals remain in the plan, subject to source verification and final selection. No manuscript changes.

#### Agreed information lifecycle framework — 3 December 2026

The researcher agreed to distinguish the two focal mechanisms by functional responsibility and temporal scope, rather than treating them as independent information types or a strict hierarchy. Both operate on information. Context management concerns selecting, organising and making information available for current execution; memory retention concerns preserving relevant information for subsequent execution. Recovery of retained information also involves context management when it is selected and loaded again. The same item of information may pass through both mechanisms, and the functions may overlap.

Use the following lifecycle categories as an analytical organising framework, not a universally recognised taxonomy or a mandatory linear sequence:

| Lifecycle function | Illustrative responsibilities |
| --- | --- |
| Information retrieval and selection | Discover and select relevant information from project sources, observations and retained memory. |
| Information organisation and loading | Structure, prioritise and supply suitable information to model calls, including dynamic context updates where applicable. |
| Information persistence and recovery | Preserve relevant findings, decisions and task state beyond the current use; support subsequent retrieval and reloading. |

Explicitly label functional responsibilities in the lifecycle figure and accompanying text: retrieval/selection and organisation/loading primarily serve context management; recording, preserving and maintaining information for subsequent use primarily serve memory retention. Recovery overlaps with context management when retained information is retrieved and loaded. For example, retrieving an existing API reference is context management, whereas retaining a requirement clarification or technical decision for a later development stage is memory retention; recovering and loading that decision involves both. These are illustrative operations, not verified treatment implementation. Do not classify all external knowledge bases, RAG, document files or vector indexes as memory retention solely because they store or retrieve information. Clarify that compaction may manage current context and support continuity; classify it by its actual function, and do not silently equate within-window compaction with cross-session persistent memory.

Include a conceptual Information Lifecycle figure at the end of 2.1.3 showing information sources, retrieval/selection, organisation/loading, active context and agent execution, persistence of relevant new information, and a feedback path from retained information to future retrieval/loading. Show that these functions may recur and overlap rather than implying a fixed pipeline. Distinguish active model context from retained information outside the current model input. Clearly label the diagram as a conceptual synthesis and support its underlying distinctions with verified literature. Do not assert that every item is saved or that recovered information is necessarily used correctly.

Guidance and enforcement describe ways of influencing or controlling information-related operations; utilisation concerns how supplied information is used. These perspectives are complementary to the lifecycle functions and should not be presented as successive levels of efficacy. The lifecycle provides the organising framework for the empirical literature in 2.3; explain it here once and refer back to it there. Keep the consequences for code quality in 2.2.

## 2.2 Code Quality in Coding Agent-assisted Development — overall direction agreed, 3 December 2026

The researcher proposed a consequence-to-measurement narrative rather than the earlier provisional separation into a standalone context management section and a later code quality evaluation section. The working direction is to establish the potential consequences of context-related problems (including loss of retained information), explain the importance of code quality in the production trading frontend setting, review existing evaluation methods, justify the two selected measures, and delimit what the measured outcomes establish. The researcher accepted the overall direction and elected to defer detailed paragraph-level and source-by-source review. The following subsection structure serves as the working outline; final titles, detailed evidence and figure/table selection are to be checked later. Memory-related consequences are included in 2.2.1; the dedicated empirical coverage is organised jointly with context management in Section 2.3. Do not infer that the agreed two-mechanism research scope has changed.

| Proposed block | Content direction |
| --- | --- |
| Consequences of context-related problems | Build on Section 2.1.3 without repeating its retrieval/adherence evidence. Review empirical evidence connecting inadequate, irrelevant, misunderstood or unavailable information, and loss of task information across iterations/stages, to incorrect implementation, missed requirements, integration defects, invalid APIs or inadequate validation where supported. Distinguish demonstrated findings from plausible examples; do not assume every defect is context-induced. |
| Importance in the study setting | Explain why the production trading frontend has limited tolerance for incorrect behaviour, including requirement-sensitive order parameters, product rules, state and risk information. The researcher identifies code quality as the primary AI adoption consideration in the actual project; frame this as study-setting motivation, not a universal industry ranking or proof of financial loss. Use verifiable domain evidence and anonymised project examples. |
| Existing evaluation practices | Review how coding-agent studies operationalise code quality and functional correctness: unit/integration/E2E or regression tests, issue-resolution benchmarks, defect records and density, static analysis, security and maintainability checks, and human review where relevant. Distinguish measurement constructs, measures, test tools, observation windows, benchmark settings and industrial evidence. Compare reported evaluation protocols rather than merely list tools. |
| Rationale for the chosen measures | Retain only E2E test pass rate and defect density (per changed KLOC) as the research outcomes. Explain their complementary evidence about checked functional behaviour and recorded defects relative to change size. Justify practical fit, availability of existing testing and defect-tracking processes, and proportionate evaluation effort in this setting, subject to verification of actual procedures. Do not equate low implementation cost with measurement validity or claim the measures are universally superior. Reserve operational definitions, eligible tests, defect attribution, observation window and statistical procedures for Chapter 3. |
| Interpretation boundaries | The two outcomes capture selected aspects of the delivered code/change; passing tests establish only checked behaviour, and recorded defect density depends on detection, attribution and exposure. Better measured outcomes do not imply overall software quality, security, maintainability, performance, usability, reliability or financial safety. Do not claim that all requirements have been met, that improvements stem specifically from context utilisation, or that delivered code is exclusively AI-generated when developers also contribute. |

Working structure (overall direction accepted; details deferred):

- 2.2.1 Context-related Risks to Code Quality
- 2.2.2 Importance of Code Quality in Production Trading Frontend Development
- 2.2.3 Code Quality Evaluation in Coding Agent Research
- 2.2.4 Rationale and Boundaries of the Selected Measures

Do not expand the outline further at this stage. Confirm detailed claims, source coverage, final wording and visual requirements during drafting.

Candidate evidence already available in the repository: research gap reference index R12–R13 and R16–R20; existing Chapter 2 material on API hallucination and context continuity; the previous measurement rationale citing Duan et al. (2026) and Egashira et al. (2026). Recheck primary-source details and actual measurement definitions before drafting. Additional direct evidence on context-related code defects, domain-specific quality consequences, evaluation methods and their limitations is needed. Do not present benchmarks or generic LLM studies as direct evidence from the study setting.

Proposed visuals: a table linking evidenced context/memory problems to observed code consequences with citations and evidence limitations; a comparison table of prior studies' measured constructs, metrics, tools/protocols, settings and limitations; and a concise table of the selected measures, what they capture, why they fit this project and what they do not establish. Consider an evidence-qualified conceptual figure only if it improves understanding over the tables. Retain explanatory prose. Final visual requirements will be confirmed during drafting, following the thesis-wide figure and table requirements.

## 2.3 Existing Approaches to Context Management and Memory Retention — structure and empirical focus agreed, 3 December 2026

The researcher agreed that context management and memory retention should be reviewed together as complementary information management functions. Organise empirical studies by the information lifecycle introduced in 2.1.3, rather than separating studies into mutually exclusive context and memory categories. A study may address multiple lifecycle functions. Do not repeat the conceptual framework, definitions, native retrieval behaviours or guidance/enforcement/utilisation discussion from 2.1.3; cross-refer to them as needed. This section focuses on concrete research designs, evaluation methods, measured results, limitations and applicability.

| Subsection | Title | Empirical focus |
| --- | --- | --- |
| 2.3.1 | Information Retrieval and Selection | Studies of structured knowledge indexes, repository retrieval, relevance selection and filtering. Examine what was implemented, the comparison condition, metrics and empirical findings. |
| 2.3.2 | Information Organisation and Loading | Studies of information organisation, progressive disclosure, dynamic context construction/loading and related interventions. Examine evidence of effectiveness and the conditions under which benefits or limitations were reported. |
| 2.3.3 | Information Persistence and Recovery | Studies of persistent memory, structured task state, session handoff, context compaction and recovery, with attention to relevance, stale information and preservation across stages or sessions. |
| 2.3.4 | Comparative Analysis | Compare the approaches across lifecycle functions, experimental settings, evidence, practical limitations and applicability to the present production frontend setting. Include combined approaches without forcing them into a separate category. |

For each substantive empirical study, examine the proposed design, experimental setup (model, agent, task/data and environment as relevant), baseline/comparison, evaluation metrics, numerical results where available, limitations and applicability. In 2.3.3, provide sufficient empirical coverage of memory retention, including information preservation, recovery, continuity and maintenance, rather than treating retrieval studies alone as evidence for both mechanisms. Do not merely summarise papers in isolation: compare approaches and explain contrasting results, including null or adverse findings. Separate empirical evidence from provider engineering reports. Distinguish externally controlled operations from model-directed actions and distinguish behaviour measurements from downstream quality outcomes. Do not treat benchmark scores as equivalent to E2E test pass rate or defect density in production development.

Use the existing reference index and literature review sources as candidate evidence, particularly R01–R11, including studies combining context management and memory retention. Verify study identities, publication status, methods, numerical findings and applicability before citation. Additional evidence may be needed to cover lifecycle functions adequately. The taxonomy is an analytical framework for the review, not a claim of research novelty or an assertion that every category has equal empirical support.

### Priority mechanisms for Chapter 4 — confirmed, 4 December 2026

The researcher identifies application-level key-value (KV) storage and retrieval-augmented generation (RAG) as the two leading candidate mechanisms for the information management system in [Section 4.2](04-experiment.md). Prioritise literature relevant to these mechanisms during source selection and empirical review, without restricting the review to them or presuming their effectiveness. Retain the agreed information-lifecycle structure rather than introducing separate technology-specific literature sections.

| Subsection | Priority evidence |
| --- | --- |
| 2.3.1 Information Retrieval and Selection | RAG for coding agents, repository and domain-knowledge retrieval, indexing, query construction, relevance filtering and retrieval limitations; compare direct key-based retrieval where relevant. |
| 2.3.2 Information Organisation and Loading | Structured key-value task state, selective context loading and organisation, integration of retrieved knowledge with active task information, and evidence on relevance and context utilisation. |
| 2.3.3 Information Persistence and Recovery | Application-level KV or structured state stores, persistent memory, recording and recovering task-acquired knowledge across stages or sessions, and retrieval-based memory with update, consistency and staleness considerations. |
| 2.3.4 Comparative Analysis | Practical fit of KV and RAG, individually and in combination, for the native Claude Code-based production frontend setting; complementary mechanisms or alternatives that offer useful evidence or design principles. |

Distinguish application-level KV storage from inference-time transformer KV caching. Search beyond the literal term "key-value" for structured task state, external memory, working memory, state persistence and handoff mechanisms. RAG is a retrieval and augmentation mechanism, not a storage technology; distinguish retrieval of existing knowledge from retention and subsequent recovery of task-acquired information. Do not assume that KV is necessarily temporary or that RAG necessarily constitutes long-term memory.

Review peer-reviewed empirical studies and clearly identified engineering evidence for actual mechanisms, comparisons, results, constraints and suitability. Include credible alternative or complementary mechanisms where they materially inform the design. Use evidence to refine the candidate two-tier architecture rather than seek only confirming evidence. No specific storage backend, retrieval algorithm, tier policy or persistence boundary is decided here. Chapter 2 should provide a defensible basis for the design selected in Chapter 4, not assert that the candidate architecture improves code quality in advance.

### Context-specific comparative analysis — confirmed, 4 December 2026

Section 2.3.4 should assess prior approaches primarily against the actual study setting and practical engineering requirements, rather than rank methods against one another or turn the review into an SLR. For each selected approach, explain what can be adopted directly, what may be unsuitable as implemented, why it is unsuitable, and what useful design principles could nevertheless be adapted. Consider compatibility with native Claude Code CLI, external implementation without modifying the LLM, the five-stage production frontend workflow, information continuity, implementation and maintenance effort, and the relevance of the evaluation setting and outcomes. Distinguish evidence from the original study from the researcher's contextual judgement. Do not dismiss complex approaches universally or claim that an adapted mechanism is effective without evidence. Avoid comparing numerical results across incompatible baselines, tasks and metrics. Include practical fit and transferable design insights in the comparative evidence table; prioritise studies that meaningfully inform the research rationale rather than exhaustively catalogue papers.

### Planned figures and tables

- Refer back to the Information Lifecycle figure in 2.1.3 instead of recreating it.
- Include a comparative empirical evidence table: study, lifecycle function(s), design/intervention, model and evaluation setting, baseline, measured outcomes, reported results, limitations and applicability. Split into manageable tables if necessary for readability. Include both single-function and integrated approaches and distinguish directly comparable from heterogeneous metrics.
- Include approach-specific architecture or information-flow figures where they materially clarify an important study's design; identify source/adaptation and avoid decorative repetition.
- Include quantitative charts or tables only where the original measurements and comparison conditions permit meaningful interpretation; do not aggregate incomparable results. Retain explanatory prose.

The section and subsection structure and empirical emphasis are agreed. Individual paper selection, paragraph-level detail, final figures/tables and source verification are deferred to the writing phase. Keep the research focus on the joint intervention and the two selected quality measures; do not introduce new research objectives.

## 2.4 Literature Synthesis — direction and visual plan agreed, 3 December 2026

The researcher accepted the synthesis plan. Keep this section concise and do not divide it into further subsections. Integrate the arguments and evidence already reviewed rather than introducing new technical concepts or independent research claims. The section should lead directly into Chapter 3.

| Paragraph | Focus | Content direction |
| --- | --- | --- |
| P1 | Synthesis of mechanisms | Integrate Section 2.1: summarise the relevant challenges in information retrieval, selection, organisation, loading, preservation, recovery and utilisation; distinguish guidance, enforcement and actual utilisation. |
| P2 | Synthesis of empirical evidence | Integrate Section 2.3: summarise reported benefits, null or adverse findings, conditions of effectiveness and limitations of existing approaches. Distinguish empirical findings from engineering recommendations and identify the unresolved evidence relevant to the present study. |
| P3 | Research rationale | Relate these findings to production frontend development in the study setting, including the domain-specific importance of code quality discussed in Section 2.2. Justify investigating context management and memory retention jointly through a native versus treatment agent harness comparison. Reconcile the rationale with the empirical research gap in Chapter 1. Do not claim an absence of prior studies or novelty without verified evidence, and do not assume the treatment is effective. |
| P4 | Evaluation direction | Reconnect to the measurement rationale and boundaries in Section 2.2: E2E test pass rate and defect density provide complementary evidence of selected aspects of code quality. Explain how the comparison leads into the methodology without claiming overall software quality improvement, measured information utilisation, or independent effects of the two mechanisms. |

### Planned synthesis figure

Place a conceptual synthesis figure near the end of Section 2.4, supported by concise explanatory prose. Show the relationship between:
- Section 2.1: information management mechanisms and challenges, including the information lifecycle.
- Section 2.2: potential code quality consequences, evaluation methods and measurement rationale.
- Section 2.3: existing approaches, empirical findings and limitations.
- Section 2.4: rationale for a context-specific empirical evaluation in production frontend development.
- Chapter 3: the joint context management and memory retention intervention (native versus treatment agent harness), evaluated using E2E test pass rate and defect density.

Use connecting lines to represent the logical synthesis of the literature and transition into research methodology, not established causal effects or a guaranteed improvement in either measure. Label the two mechanisms as components of a joint intervention, not independently evaluated treatment factors. This is an original conceptual synthesis based on the reviewed literature; cross-reference and cite the supporting sources as appropriate. Final figure rendering, numbering and source verification are deferred to the writing phase.

## Agreed overall chapter structure — 3 December 2026

The researcher accepted the four-section division of responsibilities. Sections 2.1–2.4 have agreed working structures and content directions, including the synthesis plan. Detailed source verification, final visuals and cross-chapter alignment remain pending before manuscript rewriting.

| Section | Title | Distinct responsibility |
| --- | --- | --- |
| 2.1 | Agent Harness Engineering | Explain the harness, its working mechanism, the rationale for engineering it and observed information management phenomena, including retrieval, adherence, enforcement and utilisation; introduce the lifecycle framework. |
| 2.2 | Code Quality in Coding Agent-assisted Development | Examine context-related consequences, their importance in the study setting, existing evaluation methods and the rationale and boundaries of the selected measures. |
| 2.3 | Existing Approaches to Context Management and Memory Retention | Review empirical research designs and results organised by information lifecycle functions; compare limitations and applicability to the actual production frontend development setting. Cover both focal mechanisms jointly, including integrated approaches. Do not repeat the mechanism-level background in 2.1.3 or the measurement rationale in 2.2. |
| 2.4 | Literature Synthesis | Integrate findings, reconcile the empirical research gap and explain the rationale for the study's comparison and selected outcomes, leading into Chapter 3 without claiming effectiveness in advance. |

Delivery efficiency and token consumption are not primary research outcomes. Discuss other reported outcomes only when needed to interpret prior evidence. Neither the new chapter structure nor the literature review changes the agreed joint-treatment scope or introduces additional research objectives.

## Cross-chapter writing boundary — confirmed, 4 December 2026

Chapter 1 introduces the research background, motivation, problems and purpose in an accessible and concise way; Chapter 2 substantiates those arguments through deeper technical explanation, critical analysis and empirical evidence. Necessary overlap in topics is intentional. Maintain consistent definitions, claims and scope, but adjust the level of explanation and visual detail to each chapter's purpose. Do not delete useful introductory figures or explanations solely because Chapter 2 discusses the same topic. Avoid redundant near-identical prose or figures where they provide no additional explanatory value. Within Chapter 2, preserve the agreed progression from mechanisms and observed phenomena (2.1), to consequences and measurement (2.2), to empirical designs, results and context-specific applicability (2.3), and synthesis (2.4). The research rationale is problem-driven and does not presume the treatment is effective.

The cross-chapter review of 00–02 found no substantive scope or variable conflict. The identified methodology and implementation risks (causal wording, sandbox comparability, non-treatment tools/skills/workflow, participant/task assignment, E2E comparability, defect measurement and treatment fidelity) are carried forward in [00-research-foundation.md](00-research-foundation.md) for Chapter 3 and Chapter 4. No additional primary outcomes or mechanism-level experimental arms are introduced.

## Evidence required

Use existing Chapter 2 sources and the [candidate reference index](research-gap-references.md). Verify original publications, versions, claims, metrics and applicability before drafting. Distinguish engineering reports from peer-reviewed empirical studies.

## Open questions

- Section 2.1.3 includes the agreed information lifecycle framework; verify evidence and final visual selection during drafting.
- Section 2.2 overall direction is accepted; verify detailed evidence and visual selection during drafting.
- Verify the evidence and final visual requirements for 2.1.2 during drafting.
- Section 2.3 structure and empirical focus are agreed; verify individual studies, numerical evidence, and final visuals during drafting.
- Section 2.4 synthesis plan is agreed; verify its claims against the reviewed evidence and align its final figure and transition with Chapter 3 during drafting.
