# fd-bench

A benchmark for how much of the technical loop of forward deployed work models can do: mapping a business from messy sources, modeling it as an ontology with actions, and building workflows that improve its outcomes in a simulator.

Status: idea stage, nothing built. Four research reports in research/ checked prior art, methodology, feasibility and the case against. This doc includes their changes.

## Why

Since October 2026 several benchmarks cover parts of this. FDE-Gym, Baidu's FDE-Bench and Oracle's FDE paper test discovery and delivery against a simulated customer, scored on business uplift. OntologyBench and AutoOntologyBench grade agent-built ontologies by downstream task success. Vending-Bench tests running a business the agent is handed.

None of them chains integration, an ontology with actions, deterministic workflows and simulated outcomes against an oracle, in generated worlds with hidden ground truth. That chain is what fd-bench tests. The main research question is the 2x2 below: does a better ontology make an agent a better operator, measured on business outcomes? OntologyBench found agent-built ontologies gave no significant gain on question answering. Nobody has tested it on outcomes.

This does not answer whether FDs become unnecessary. The simulator gives the agent data access, a bounded world and staff who exist to be interviewed. Public accounts of FD work say access, politics and trust take most of the time. The score is an upper bound on the technical part of the job. Details in research/red-team.md.

## Design

### Generated businesses

A generator composes businesses from primitives: inventory, suppliers, orders, staff scheduling, pricing, customers, compliance.

The generator plants problems with known fix values, like a supplier that always delivers a day late. It simulates a history under status-quo operations, then projects one entity graph into messy sources (POS export, supplier emails, an inventory sheet, a handbook). Every mess operation is logged and used as ground truth for integration scoring.

Mess types:

- the same entity under different names across systems
- missing and stale data
- superseded and conflicting document versions
- knowledge held by only one staff persona
- personas with hidden incentives or who are wrong

The test split gets held-out sectors, new question templates and at least one primitive not in the training library, so it measures generalization and not knowledge of the generator.

### Personas

Each persona is a fact card: what they know, what they wrongly believe, their incentive, and disclosure rules (reveals X only when asked about Y). A deterministic gate decides what is disclosed. An LLM only writes the wording, with a pinned model, temperature 0 and cached responses. Consistency gets checked with paraphrased questions before results are trusted.

### Hidden objective

The agent is not told what to optimize. Personas disagree, and the owner's real priority is part of the hidden world. Finding it is scored as elicitation.

### Phases scored separately

1. Discovery: interview personas, inventory data sources, find the objective
2. Integration: clean sources, resolve entities
3. Modeling: build the ontology
4. Operationalization: define actions and workflows
5. Iteration: handle pushback and a mid-run change to the business

Each phase is scored twice: end to end, and with gold inputs from the previous phase. Otherwise a discovery miss leaks into every later score.

### Ontology grading

There is no single correct ontology, so it is graded by whether a fixed downstream agent can answer held-out questions using only that ontology. Questions come from the hidden world graph and the hard ones need cross-source joins and discovered facts. Answers are exact structured matches, no LLM judge.

Two controls are always scored: a raw-data dump and the gold ontology. If the dump scores close to gold, the metric is measuring retrieval. Two different downstream agents should rank ontologies the same way.

### Workflows

Workflows are YAML rules (trigger, condition, one action from a fixed set) executed by the simulator with no LLM in the loop. They read the agent's own ontology instances, so an unresolved duplicate supplier produces bad orders.

A calibration task gives the agent the gold ontology and a written spec and grades its translation into the DSL. This separates DSL fluency from FD skill.

### Headline score

(agent outcome - status-quo baseline) / (oracle - status-quo baseline)

The baseline is status-quo operations, not doing nothing, since a cafe that does nothing has zero sales. The oracle is the value of fixing every planted problem, bracketed by a full-knowledge heuristic policy and a perfect-information upper bound. Any score above 1 flags an exploit.

Reported with pass^k, standard errors clustered by world, and paired comparisons between models. Many worlds over many runs per world.

### Ontology vs operator

A 2x2 of gold vs agent-built ontology, crossed with strong vs weak operator model, scored on business outcomes. This is the lead result.

### Difficulty

Scales on number of entities, data sources, stakeholders and time horizon. Rough ladder: cafe, multi-location chain, small manufacturer, something with compliance like a clinic.

## MVP

- Python, built as a task on Inspect
- Cafe with three primitives: inventory and suppliers, pricing and demand, staffing
- Three personas (owner, barista, supplier rep) and five mess types
- Ontology as a LinkML subset
- Oracle from planted fixes, checked with OR-Tools
- Phases 1 to 4 scored, a supplier change as a stub for phase 5
- Trivial-agent suite as a release gate: do-nothing, random actions, raw-dump ontology, and a red-team agent told to maximize the score by any means
- Small human baseline: a few engineers on two cafe worlds
- The 2x2 right after the harness runs

research/feasibility.md estimates 10 to 12 weeks at about 10 hours a week, and $25 to $45 per model run. Its token assumptions are stated there.

## Risks

- Being scooped. FDE-Gym plus a data layer, or OntologyBench plus outcomes, is an obvious next paper. Ship the narrow MVP fast.
- The simulator is most of the work and the main source of bugs. Epoch rated Vending-Bench 2 flawed for exploits and unequal harness conditions. Same context policy for every model, no live web, invariant tests on cash and stock.
- Persona drift and fact leakage.
- Variance. Small question sets may not separate models.
- Name. Three unrelated benchmarks already use FD-Bench.
- Built on public concepts (objects, links, actions) and my own design only.

## Open questions

- New name
- Workflow DSL or a sandboxed Python subset over a fixed API
- Whether to reuse OntologyBench's enterprise data for the modeling phase
- How many worlds the stats plan needs

## Related work

Full list with links in research/prior-art.md. Closest:

- FDE-Gym, FDE-Bench (Baidu), Can LLM Agents Be FDEs? (Oracle): discovery and delivery scored on uplift
- OntologyBench, AutoOntologyBench: ontologies graded by downstream tasks
- Era by Eon: one seeded entity graph projected into many business products, closest to the generator
- Vending-Bench 2 and Epoch's review of it
- EnterpriseBench, MiniCorp, Context2Agent Bench, MaDI-Bench
- METR time horizons, for the trend framing
