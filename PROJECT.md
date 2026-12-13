# fd-bench

A benchmark for how close models are to doing forward deployed work end to end: mapping a whole business from messy sources, modeling it as an ontology, and building actions that improve its outcomes.

Status: idea stage. Nothing built yet.

## Why

Vending-Bench tests whether an agent can run a business it was handed tools for. Ontology benchmarks like CQ4OE test whether a model can write an OWL ontology against a gold standard. Neither tests the step in between, going from a messy business to a model of it and then to operations that move a metric. That step is most of what an FD does.

I want a number that answers "how much of an FD's value can a model capture today" and a curve of how that changes across model releases.

## Design

### Generated businesses

A generator composes businesses from primitives: inventory, suppliers, orders, staff scheduling, pricing, customers, compliance. Each world has hidden ground truth, like a supplier that always delivers a day late.

The generator injects mess on top:

- the same entity under different names across systems
- missing and stale data
- knowledge held by only one staff persona
- documents that contradict the data
- personas with hidden incentives or who are wrong

Whole sectors are held out for the test split.

### Phases scored separately

1. Discovery: interview personas, find and inventory data sources
2. Integration: clean sources, resolve entities
3. Modeling: build the ontology
4. Operationalization: define actions and workflows
5. Iteration: handle pushback and a mid-run change to the business

The ontology is not graded against a gold ontology, since there is no single correct one. It is graded by whether a fixed downstream agent can answer held-out questions using only that ontology.

Workflows are written in a small DSL and executed by the simulator without an LLM in the loop. This tests whether the agent built a system, and keeps runs cheap and deterministic.

### Headline score

Share of achievable value captured:

(agent outcome - do-nothing baseline) / (oracle - baseline)

The oracle is the best policy with full knowledge of the hidden world. Later, human FD baselines on easy worlds give a second reference point.

### Difficulty

Scales on number of entities, data sources, stakeholders and time horizon. Rough ladder: cafe, multi-location chain, small manufacturer, something with compliance like a clinic.

### Ontology vs operator

A 2x2 of gold ontology vs agent-built ontology, crossed with strong vs weak operator model. This isolates how much the ontology itself contributes to outcomes.

## MVP

- Generator with 3 to 4 primitives in one sector (food service)
- Simulator with oracle and do-nothing baseline
- Phase breakdown scoring
- One or two models run end to end

Multi-sector worlds and human baselines come after.

## Risks

- The simulator is most of the work and the main source of bugs. Epoch rated Vending-Bench 2 flawed for exploitable environment issues, so the sim needs adversarial testing before any results mean anything.
- Persona-based discovery depends on an LLM playing the staff. Their consistency needs checking.
- Built on public concepts (objects, links, actions) and my own design only.

## Open questions

- Ontology format: typed schema in code, JSON, or something RDF-like?
- What the workflow DSL needs to express
- How to generate held-out questions that don't leak through the world description
- Which language for the simulator

## Related work

- Vending-Bench and Vending-Bench 2 (Andon Labs)
- Project Vend (Anthropic and Andon Labs)
- CQ4OE, OntoURL, NeOn-GPT (LLM ontology generation)
- CRMArena, CRMArena-Pro, tau-bench (agents on business systems)
- METR time horizons (for the trend framing)
