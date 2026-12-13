# fd-bench: prior art and novelty

Checked 2026-12-13. Public sources only.

## 1. Verdict

The gap is real but much narrower than PROJECT.md's "Why" section claims. Since October 2026, two "FDE" benchmarks cover discovery plus delivery scored on business uplift, and two ontology benchmarks grade built ontologies by downstream task success. Nobody yet chains integration, ontology (with actions), deterministic workflows and simulated outcomes against an oracle in generated worlds with hidden ground truth. That chain, plus the ontology x operator 2x2 on business outcomes, is the open part.

## 2. Closest existing work

**FDE-Gym** (Oct 2026), https://arxiv.org/abs/2610.22350. 95 tasks, 20 scenarios, 18 sectors, 130+ scripted stakeholders, live customer systems, score = business uplift normalized so unchanged = 0 and expert reference = 1. Closest thing to fd-bench. Misses: data integration, ontology building, generated worlds, oracle. Best model 0.56, 14/95 resolved at L3.

**FDE-Bench, Baidu** (2026), https://arxiv.org/abs/2610.14539. 49 real customer cases (optimization, ML) from underspecified requests, simulated customer, quality normalized to the accepted FDE solution. Misses: ontology, integration, simulator, requirement changes (authors note the customer never revises). Note the name clash; a second "FDE-Bench" (2609.27571) covers deployment config, and "FD-Bench" is used by three unrelated benchmarks.

**Can LLM Agents Be FDEs?, Oracle** (late 2026), https://arxiv.org/abs/2611.03551. One real text-to-SQL engagement, discovery against a simulated customer then model delivery. Best models recover about 80% of withheld requirements. Single engagement, no ontology or ops.

**OntologyBench, HKUST** (7 Dec 2026), https://arxiv.org/abs/2612.10226. Construct, use and repair ontologies over 109 messy enterprise data units; gold ontologies add 8.2 to 13.2 points, auto-built ones give no significant gain. Misses: actions, interviews, business outcomes. Code: github.com/HKUST-KnowComp/OntologyBench.

**AutoOntologyBench** (Nov 2026), https://arxiv.org/abs/2611.27734. Task-grounded ontology grading across 19,947 tasks with native verifiers; expert reference beats agent ontologies by 13 points. Not business data, no outcomes.

**EnterpriseBench** (2026), https://arxiv.org/abs/2609.37658. MBA consulting cases with an interviewer that reveals facts only when asked, plus Beer Game and an enterprise digital twin scored on earnings. No integration or modeling.

**MiniCorp** (2026), https://arxiv.org/abs/2610.05912. E-commerce firm sim with a fidelity-checked market and shock scenarios. Agents operate, they do not discover or model.

**Context2Agent Bench** (2026), https://arxiv.org/abs/2611.40555. Builder agent turns messy docs into a support agent, with conflicting and stale policy stages. Closest on "build a system, then grade the system".

**Vending-Bench 2 / Andon stores**, https://epoch.ai/benchmarks/vending-bench-2/review. Operate a given business; Epoch rated it Flawed for an exploitable sim and unequal harness conditions. Andon runs a real store and a Swedish cafe, no new benchmark announced (https://latent.space/p/andon). Prosus released an open Apache 2.0 vending sim in Sep 2026.

**MaDI-Bench** (2026), https://arxiv.org/abs/2606.30371. End-to-end table integration: schema matching through entity matching and fusion. Integration only.

**Older baselines:** TheAgentCompany (LLM colleagues, checkpoint scoring, https://arxiv.org/abs/2412.14161), CRMArena-Pro (Salesforce sandbox, personas, https://arxiv.org/abs/2505.18878), tau2-bench (https://arxiv.org/abs/2506.07982), WorkArena (https://arxiv.org/abs/2403.07718), GDPval (one-shot deliverables, 44 occupations, https://openai.com/index/gdpval), CQ4OE (gold-fragment OWL grading, structural F1 26.7 to 33.7%, https://arxiv.org/abs/2609.26029), OntoURL (https://arxiv.org/abs/2505.11031), NeOn-GPT (https://arxiv.org/abs/2412.02035), Text2KGBench (https://arxiv.org/abs/2308.02357), Spider 2.0 and BIRD (https://arxiv.org/abs/2411.07763, https://arxiv.org/abs/2305.03111). Each covers one slice.

**Industry:** Palantir's public docs describe an "AI FDE" agent that edits objects, links and actions and builds pipelines (https://palantir.com/docs/foundry/ai-fde). Public commentary (FDE Academy, Decagon's AIE talk) says AI shifts FDE work toward deciding what to build, not that it replaces FDEs.

## 3. Borrow

- FDE-Gym: instruction levels L0 to L3 (same world, less given), stakeholder contact costs, "resolved" threshold, misdirected sponsor request.
- FDE-Bench: normalize to a human reference as well as the oracle; multi-judge clarification scoring with human audits of simulated answers.
- OntologyBench and AutoOntologyBench: gold vs built ontology ablation, namespace-only stub control, repair phase with held-out questions.
- Context2Agent: superseded and conflicting document versions as a mess type; separate builder failures from runtime failures.
- Epoch's review: adversarial sim testing, matched context handling across providers, no live web inputs.
- MiniCorp: validate sim dynamics against known empirical patterns.
- MaDI-Bench: step-wise plus end-to-end integration metrics.

## 4. Risk someone ships it first

High. FDE-Gym (48+ authors), Baidu and Oracle all used the FDE framing within two months, and OntologyBench appeared six days ago. The obvious next papers are FDE-Gym with a data/ontology layer or OntologyBench with outcomes. Andon has said nothing about this. Ship a narrow MVP fast, lead with what is actually new (generated worlds with oracle, actions in the ontology, deterministic workflow DSL, the 2x2), rename the project, and rewrite the "Why" section, which now overstates the gap.
