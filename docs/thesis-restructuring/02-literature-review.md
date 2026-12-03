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
| 2.1.1 | Agent Harness | Introduce the harness directly, its role, architecture, runtime interaction mechanism and representative engineering practices; locate context management and memory retention within it. |
| 2.1.2 | Prompt and Context Engineering | Explain why additional harness engineering may be warranted beyond prompt design and context provision within a native harness; review their roles, evidence, limitations and relationships without presuming superiority. |
| 2.1.3 | Information Retrieval Mechanisms in Coding Agents (working title) | Address the supervisor's questions through native retrieval, instruction-based guidance, enforcement and information utilisation; transition to context management. |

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
| P4–P5 | Context engineering and limitations | Review information provision, relevance, completeness, organisation and dynamic changes during execution, using representative literature and evidence. Distinguish static context provision from runtime information management without treating all context engineering as static. Leave detailed context management and memory retention approaches for their dedicated sections. |
| P6 | Rationale for harness engineering | Synthesise the relationship: prompt and context engineering remain important, and harness engineering can integrate these concerns with execution, tools, state and feedback. Do not assume that additional mechanisms are universally necessary or superior, or that they improve code quality before evaluation. |

#### Planned table and figure

Use a comparison table covering primary concern, representative approaches, reported benefits, limitations and relationship to coding agent execution for prompt engineering, context engineering and harness engineering. Populate evidence from verified sources. Refer back to the sequence diagram in 2.1.1. A supplementary conceptual diagram may be considered only if it adds explanatory value beyond the existing diagrams and table; avoid a linear hierarchy implying that one approach replaces another. Final visual and source details remain pending the drafting review.

The placement of any underlying model principles and the transition to the two focal mechanisms depend on the forthcoming decision about 2.1.3.

### 2.1.2 Prompt and Context Engineering — narrative direction agreed, 3 December 2026

Following the definition and working mechanism of an agent harness in 2.1.1, ask why engineering the existing/native harness may be warranted rather than relying solely on improved prompts or supplying additional context. This is a rationale for investigating the treatment, not a claim of universal necessity or superiority.

| Paragraph | Focus | Content direction |
| --- | --- | --- |
| P1 | Rationale question | Can better instructions and relevant information alone address the practical challenges within an existing coding agent harness? |
| P2–P3 | Prompt engineering | Brief definition, representative evidence, and limitations; distinguish instruction clarity from information availability and adherence. |
| P4–P5 | Context engineering | Define the approach; review evidence and limitations of information provision, selection, organisation and dynamic availability. Do not equate more context with better performance. |
| P6 | Harness engineering rationale | Explain how instructions and information design can be implemented within the surrounding runtime environment. Present additional engineering as a candidate response, not proven superiority. |

Reuse the login example where useful. Include a comparison table covering primary concerns, representative mechanisms, evidence, limitations and relationships among the engineering approaches. Do not draw an unsupported linear hierarchy or repeat the architecture and sequence figures in 2.1.1. Specific paragraph details and any further figures remain subject to drafting review.

### Design rationale questions raised by the supervisor — open, 3 December 2026

The researcher reported three related challenges: evidence that the native harness has limitations; evidence supporting a structured knowledge index as a possible response; and how adherence to the supplied references can be established. Distinguish information availability, actual retrieval/adherence, utilisation and downstream code quality. Do not claim the treatment is effective before evaluation. A map/index is guidance unless a verified external mechanism enforces retrieval or loading; even enforcement of loading does not establish correct model utilisation. Inspect actual treatment implementation and available traces before making claims. The study measures E2E test pass rate and defect density, not retrieval efficiency, context utilisation or reference adherence; any direct mechanism check must be separately justified and supported by actual evidence, not silently introduced as another research outcome.

Candidate evidence for further review:
- Liu et al. (2024), [Lost in the Middle](https://aclanthology.org/2024.tacl-1.9/): position-dependent use of long input contexts; not direct evidence about the production Claude Code setting.
- Shi et al. (2023), [Large Language Models Can Be Easily Distracted by Irrelevant Context](https://proceedings.mlr.press/v202/shi23a.html): distractor effects in reasoning tasks; general rationale, not proof of the treatment.
- [Claude Code memory documentation](https://code.claude.com/docs/en/memory): instruction files provide guidance rather than enforced configuration; check the version and features actually used in the study.
- [OpenAI harness engineering](https://openai.com/index/harness-engineering/): structured knowledge entry point and progressive disclosure as an engineering precedent, not controlled evidence of the proposed treatment's effectiveness.
- Gloaguen et al. (2026), [Evaluating AGENTS.md, v3](https://arxiv.org/html/2602.11988v3), particularly Sections 4.2–4.3 and Figure 4: generally followed instructions do not establish improved task resolution or faster relevant-file discovery; repository overviews did not meaningfully improve the relevant-file discovery proxy in the evaluated settings. Preserve this counterevidence and distinguish the actual treatment from a static overview only if implementation evidence warrants it.

The researcher subsequently proposed the retrieval-focused narrative below for 2.1.3. Avoid unrelated model architecture or repeated runtime exposition.

### 2.1.3 Information Retrieval Mechanisms in Coding Agents — researcher's proposed narrative, 3 December 2026

Working title, pending final wording. The researcher proposes that this subsection directly address the supervisor's questions about the limitations of native information retrieval, the rationale for structured reference guidance, and whether agents actually follow and use the supplied references. Build an evidence-led argument rather than repeating the agent loop or introducing unrelated LLM internals.

| Paragraph | Focus | Content direction |
| --- | --- | --- |
| P1 | Native information retrieval | Explain how an existing coding agent discovers information without additional project-specific indexing or guidance: for example, agent-directed keyword search (grep), file discovery, source inspection and log reading. Do not equate the absence of added guidance with the absence of a native harness or claim that native retrieval is always unguided. Verify the tools and behaviour of the relevant agent version. |
| P2 | Instruction-based guidance | Explain provider recommendations for repository instruction files (CLAUDE.md, AGENTS.md where supported), reference pointers and concise project-specific knowledge. Use Anthropic's distinction between contextual guidance and enforced configuration. Check support and loading behaviour for the version used in the study; distinguish Anthropic's recommendations from those of other providers. |
| P3–P4 | Guidance: evidence, non-adherence and consequences | First establish empirical evidence that instruction files can influence agent behaviour, then examine evidence of incomplete adherence, the circumstances or instruction categories associated with lower compliance, and observed consequences. Distinguish not following a reference, following incorrect or redundant guidance, failing to locate relevant files, and following guidance without a downstream benefit. Do not infer causation or concrete defects from adherence measurements alone. |
| P5 | Enforcement | Review existing work on externally controlled retrieval, context loading, tool restrictions and execution gates where relevant to information retrieval. Explain the intervention, measured outcomes, findings and limitations. Distinguish deterministic execution/loading from model-directed retrieval and from natural-language prohibitions. A prescribed retrieval procedure is not proof of accurate retrieval, and a loaded file is not proof of correct utilisation. |
| P6 | Utilisation | Review empirical work on whether supplied information is correctly used, including relevance, distractors and long-context limitations. Explain how existing work measures utilisation or downstream performance, and its limitations. Distinguish direct utilisation evidence from indirect task outcomes; do not claim that our study measures utilisation. |
| P7 | Synthesis and transition | Summarise evidence across guidance, enforcement and utilisation; establish the rationale for investigating context management, while leaving the efficacy of the actual treatment open. Transition to 2.2. |

Guidance, enforcement and utilisation are analytical perspectives, not a universally recognised taxonomy or a mandatory progression. Guidance and enforcement concern how behaviour or information availability can be influenced or controlled; utilisation concerns how the model uses the information. Do not imply all treatment mechanisms are enforced before inspecting the actual implementation. Keep this section focused on the foundation of the design rationale; detailed context management approaches and memory retention remain for later sections.

#### Candidate evidence and verification notes

- [Claude Code documentation: How Claude remembers your project](https://code.claude.com/docs/en/memory), especially "Write effective instructions": CLAUDE.md is context rather than enforced configuration; long or conflicting instructions may reduce reliable adherence. Provider documentation is not independent empirical evidence. Verify the historical version/configuration actually used.
- Gloaguen et al. (2026), [Evaluating AGENTS.md, v3](https://arxiv.org/html/2602.11988v3), Sections 4.2–4.3 and Figures 4–5: tool-use recommendations influence observed behaviour, but context files did not significantly improve resolution rates and did not meaningfully reduce the relevant-file discovery proxy in the evaluated settings. Appendix B reports a different pattern when other documentation is removed. Use balanced findings; adherence is not equivalent to utility.
- Voria et al. (2026), [Do They Do as They Are Told? Investigating Coding Agents' Adherence to Explicit Instructions in Context Files](https://arxiv.org/html/2611.13709v1), preprint, Section 4.3: across 2,053 evaluated instructions, mean per-instruction compliance was 59.8%; 54.4% were followed in all observed applicable commits and 37.3% in none. Testing instructions showed lower compliance than implementation-detail instructions, including sensitivity analysis; the development-process gap was not robust to stricter applicability thresholds. Many instructions have few applicable commits, and commit-level observable compliance does not measure reference-reading behaviour or directly establish defects. Verify methodology and publication status before citing.
- [Claude Code hooks guide](https://code.claude.com/docs/en/hooks-guide): event-driven programmatic execution and rule enforcement are implementation examples, not independent evidence of effectiveness. Verify relevant version and applicability.
- Xia et al. (2025), [Demystifying LLM-based Software Engineering Agents](https://conf.researchr.org/details/fse-2025/fse-2025-research-papers/85/Demystifying-LLM-based-Software-Engineering-Agents): Agentless is a candidate study of externally structured localisation, repair and validation. It does not establish enforced adherence to reference files or isolate the effect of retrieval alone.
- Zhang et al. (2023), [RepoCoder](https://aclanthology.org/2023.emnlp-main.151/): candidate empirical work on programmatically organised iterative retrieval and generation in repository-level completion. Distinguish completion from autonomous task execution.
- Retain Liu et al. (2024) and Shi et al. (2023) from the supervisor-question record for utilisation; seek direct coding-agent evidence and relevant enforcement studies. Do not treat generic retrieval benchmarks as evidence of strict instruction enforcement.

#### Planned visuals (proposed, to confirm)

- Figure near P1–P2: contrast agent-directed repository exploration with index-guided retrieval, showing that the model may choose to follow or bypass a pointer. Do not portray either as the actual trace of a study condition.
- Table near P3–P6: representative empirical studies by analytical perspective (guidance, enforcement, utilisation), mechanism, measured outcome, finding and limitation. Include adverse and null findings. Consider a small chart of verified instruction adherence results if it adds interpretive value; preserve denominators and measurement caveats.
- A brief synthesis diagram is optional only if it adds clarity beyond the comparison table and preceding figures. Avoid depicting guidance → enforcement → utilisation as guaranteed improvements.

The researcher has supplied the narrative; the exact title, paragraph granularity, visual selection and evidence coverage remain working decisions until confirmed. No manuscript changes.

## Remaining chapter structure — provisional

Review each section sequentially. Context management, memory retention, code quality evaluation and literature synthesis are candidate subsequent sections; exact structure and subsection titles are not yet agreed. Delivery efficiency and token consumption are no longer primary research outcomes.

## Evidence required

Use existing Chapter 2 sources and the [candidate reference index](research-gap-references.md). Verify original publications, versions, claims, metrics and applicability before drafting. Distinguish engineering reports from peer-reviewed empirical studies.

## Open questions

- Review whether 2.1.3 still warrants a standalone subsection after relocating the agent execution sequence to 2.1.1; confirm the placement of any remaining model-level principles.
- Verify the evidence and final visual requirements for 2.1.2 during drafting.
- Confirm the remaining subsections and their content boundaries sequentially.
