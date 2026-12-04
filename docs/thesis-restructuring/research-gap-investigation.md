# Research Gap Investigation

Date: 3 December 2026

Status: Narrative direction aligned with the researcher; individual evidence and manuscript wording pending verification. This is a planning and handoff record, not thesis正文 or a systematic literature review.

## Purpose and scope

Follow the confirmed [Research Foundation](00-research-foundation/index.md) and [Introduction plan](01-introduction/index.md). The investigation concerns context management and memory retention as a combined intervention, implemented in an agent harness built on Claude Code CLI, evaluated against the native agent harness in production frontend development. The shared workflow has five stages. Outcomes are E2E test pass rate and defect density (defects per changed KLOC); operational definitions remain open. The two-condition study cannot estimate separate component effects.

The central contribution is empirical evidence in a particular development environment, not novelty of the two mechanisms, a ranking of competing techniques, or an evaluation of agent harness engineering as a whole.

## Relevant literature

The [reference index](research-gap-references.md) preserves 20 candidate sources. The investigation found examples of positive, negative and mixed findings, benchmark and field settings, and multiple evaluation measures. The list is targeted rather than exhaustive; it cannot establish the absence of comparable work or the prevalence of particular methods in the whole field. All claims below are candidate literature-based interpretations from the discussion and require source/version and full-text verification before manuscript citation.

## Literature comparison matrix

Compare representative studies with the requirements and constraints of the present application, rather than exhaustively ranking studies against one another. Use the table as an internal evidence map; Chapter 1 should use a much smaller, selective table. R-numbers refer to the reference index.

| Ref | Mechanism or contribution | Setting / measurement | Relevance and limit for this study |
| --- | --- | --- | --- |
| R01 | Iterative repository retrieval; reported positive results | Code completion; completion performance | Context selection evidence, not full development workflow |
| R02 | Agent-computer interface | Repository issue resolution | External environment matters, but intervention includes several mechanisms |
| R03 | Repository context files; no consistent success improvement | Coding task benchmarks; success and inference cost | Counterexample to assuming more context is beneficial |
| R04 | Retained verbal reflections; positive programming results | Repeated attempts; HumanEval pass@1 | Retained information can be useful; not production stage continuity |
| R05 | Continual learning and semantic memory | Chronological repository issues; accuracy/transfer/forgetting | Cross-task memory, not necessarily within-task continuity |
| R06 | Controlled memory system evaluation; predominantly negative comparisons | Repository tasks with historical trajectories; resolution | Strong counterevidence; inspect task selection and memory definitions |
| R07 | Historical memory relevance and compression; mixed effects | Repository history tasks; task success | Relevant memories may still cause failures; cross-task focus |
| R08 | Context management and retained history; reported positive benchmark results | Long-horizon SWE tasks; solved rate | Joint mechanisms already studied; trained model may not suit existing commercial LLM constraints |
| R09 | Developer-agent co-management of memory; reported positive task scores | Controlled full-stack projects across sessions; task score | Close counterexample to mechanism novelty; not ongoing production work or the same outcome measures |
| R10 | Structured features, progress files, Git history, verification | Long-running web agent engineering demonstration | Practical precedent, not isolated causal evaluation or peer-reviewed experiment |
| R11 | Context compaction and retained summaries | Real usage telemetry plus benchmark; quality and cost | Real usage data already exists; distinguish telemetry from controlled mechanism evaluation |
| R12 | Visual software benchmark | Historical JavaScript issues; resolution | Frontend-related evidence exists; historical issue replay differs from live delivery |
| R13 | Sequential web tasks | Web benchmarks; Playwright E2E tests and pass measures | E2E and frontend benchmarks already exist; verify exact test versus task denominator |
| R14 | Human–AI context gap observations | Qualitative React/TypeScript development case | Candidate evidence for 1.2.1 and 1.2.2; not causal, production status unconfirmed |
| R15 | AI-assisted developer productivity experiment | Real open-source developer tasks; completion time | Field-like evidence and transferability issues; not focal treatment or code quality endpoint |
| R16 | Structured requirements and generated web systems | Web system scenarios and GUI tests | Functional verification precedent; multiple mechanisms bundled |
| R17 | Functional website generation benchmark | From-scratch websites; GUI agent test accuracy | Functional behavior testing; not identical to fixed E2E suites |
| R18 | AI assistant adoption and software defects; mixed results | Industrial records; defect density/severity | Defect density is already used; confirm denominator, attribution and observation window |
| R19 | Expert–AI hybrid workflow; reported test and defect outcomes | Industrial Wi-Fi sensing; test pass rate and standardized defect introduction rate | Important measurement precedent; different domain, treatment and time-normalized defect metric |
| R20 | AI-generated code, quality and review analysis at scale | Industrial code changes and production outages | Task selection and confounding matter; not an evaluation of the focal mechanisms |

## Agreed central argument

Problem-driven, not technology-driven. Existing research is substantial and should be acknowledged rather than dismissed as insufficient or irrelevant. The engineering objective is code quality in a production trading frontend. Context management and memory retention are selected feasible means to investigate that objective; they are not ends in themselves. The study does not seek the universally best context or memory technique.

### Layer 1 — Empirical debate

Present representative positive and negative findings together, without assuming benefits. R01/R03 and R04/R06/R07 are useful candidate contrasts; R08/R09 and R10 establish that combined or overlapping approaches already exist. These studies are not necessarily contradictory in a strict causal or statistical sense: their interventions, baselines, tasks and outcomes differ. Do not compare numerical effects as if they measured the same construct.

### Layer 2 — Practical applicability

The comparison reference point is the actual development environment, not other papers. Select a few examples of relevant approaches and discuss their practical fit, technical feasibility, development setting, sample and measurement.

- The treatment operates at the external harness level, without modifying the underlying LLM. Training specialized models or changing internal model behavior may not be feasible under the present engineering constraints; do not label other work as over-engineering in the abstract.
- Prior work includes benchmarks, controlled web development and real developer tasks; acknowledge the evidence and distinguish these from ongoing production frontend development.
- Prior measures include task resolution, pass@1, functional tests and defects. Different measures serve different goals. E2E test pass rate and defect density are chosen for the study's practical quality objectives, not as novel metrics or necessarily superior universal measures.
- Do not turn Section 1.2.3 into an SLR or an exhaustive pairwise comparison of 20 papers. Detailed technical and methodological analysis belongs in Chapter 2.

### Layer 3 — Domain-specific motivation and empirical need

Characterize the product before explaining the need for evaluation. Production trading frontend development can involve precise order parameters, product-specific rules, real-time state and risk-related information. Potential frontend defects may cause incorrect order input, misleading margin or position displays, stale market information, or other incorrect user-facing behavior; in some circumstances these can contribute to financial consequences.

These are illustrative risk scenarios, not verified incidents or quantified losses in the team. Substantiate domain-specific claims with credible sources or verified, appropriately anonymized facts about the system. Avoid claiming every error causes financial loss or framing the study as measuring trading safety.

The relevant question is whether the selected, practically implementable joint intervention has observable code quality effects in this development environment. The study does not need to establish which mechanism is better or which research approach is universally optimal.

## Evidence-supported research gap (provisional)

The reviewed literature supports a rationale for context-specific empirical evaluation: related mechanisms and measures are already studied, findings vary, and the setting and quality outcomes of the present study are important to its practical purpose. The reviewed set does not establish that a comparable study is absent. Do not assert scarcity of research or a universal lack of consensus based on this targeted search. The contribution is additional empirical evidence in the stated environment, subject to design and measurement limitations.

## Counterevidence and limitations

- Joint context and memory approaches exist (R08–R11); novelty of combining them is not established.
- Context and memory may have positive, null or negative effects (R03, R06, R07, alongside positive studies). Results cannot be assumed to transfer.
- Frontend benchmarks, sequential web tasks, real developer studies and industrial empirical studies exist (R12–R15, R18–R20).
- E2E-related tests, defect density and combined functional/defect indicators are precedented (R13, R16–R19). Do not equate task pass rate with E2E case pass rate or standardized defect introduction rate with defects per changed KLOC.
- Some sources are preprints, engineering reports or partially reviewed abstracts. The reference list and evidence map are not a systematic search or final critical appraisal. Numerical claims, bibliographic metadata, versions and study details must be checked against original sources.
- Domain risk motivates code quality research but financial loss and trading safety are not measured outcomes.
- The two-condition design estimates the combined intervention comparison, not individual mechanism effects. Comparable models, tools, testing, review, workflow and other conditions must be verified; confounding and task complexity matter. A null or negative result remains a meaningful empirical finding, subject to precision and validity.

## Proposed research gap statement (draft, not approved manuscript wording)

> Existing studies have demonstrated both the potential benefits and limitations of context management and memory retention in coding agents. However, these findings are obtained under different technical approaches, development settings, and evaluation conditions. In production trading systems, where frontend defects may have significant financial consequences, the practical effects of these mechanisms on code quality warrant empirical investigation within the existing development environment.

The final wording should distinguish potential effects from established effects, specify the combined treatment and avoid implying that measured code quality proves financial safety. Verify evidence for the trading-system motivation and explain the specific empirical contribution without a blanket absence claim.

## Implications for Chapter 1

Retain the existing four-paragraph structure of Section 1.2.3; refine the content, not the chapter structure.

| Paragraph | Focus | Agreed direction |
| --- | --- | --- |
| P1 | Existing empirical findings | Acknowledge substantial research and use representative positive/negative results to establish the empirical debate. |
| P2 | Practical applicability | Compare selected existing approaches, settings, samples and outcomes with the actual engineering requirements and constraints. Do not perform an exhaustive cross-paper comparison. |
| P3 | Domain-specific motivation and empirical need | Explain production trading frontend characteristics, potential business consequences of defects and why the code quality question warrants evaluation in this setting. |
| P4 | Research direction | Introduce the comparison of the combined context management and memory retention treatment with the native agent harness, using E2E test pass rate and defect density. Do not predict improvement. |

For 1.2.1 and 1.2.2, consider R03, R06, R07, R11 and R14 for specific limitations, keeping the distinction between missing information, retained information and use of available information. General LLM or benchmark evidence does not establish a specific native Claude Code limitation without version/configuration evidence.

Planned table: a selective representative-study versus application-requirements comparison, with citations. Possible figure: product characteristics → code quality concern → selected combined intervention → empirical evaluation. Label it a conceptual research motivation, not a causal result.

## Implications for Chapter 2

Use the reference index as a candidate reading list. Review mechanisms and their results, including counterevidence; compare practical applicability and constraints; substantiate outcome selection and operational definitions. Give detailed synthesis of relevant studies and limitations, rather than simply repeating Chapter 1 or cataloguing all 20 sources. The Chapter 2 structure remains subject to separate review.

## Open verification items

1. Verify original papers and versions, especially newly identified preprints; obtain full methods for R18/R19 and confirm the exact test and defect measures.
2. Search for credible evidence on trading frontend risk and verify team-specific facts before drafting.
3. Confirm actual treatment boundaries, native agent configuration, and comparable workflow and evaluation conditions in later chapter reviews.
4. Select a small number of representative papers for Section 1.2.3 and confirm exact wording and citations during drafting.

## Handoff

The main restructuring conversation should read this file and the reference index, reconcile the confirmed narrative direction with the existing Section 1.2.3 plan, and continue Chapter 1 review. Do not silently alter the confirmed research foundation or write the manuscript during the planning phase. No change to the manuscript, existing planning files, or main branch is made by this record.
