# fd-bench

A small personal benchmark for testing how well LLM models handle forward-deployed style work: reading messy business files, building a clean business model (an ontology), and running a simulated cafe.

Status: planning. Nothing is built yet. The earlier research notes in research/ explored a full academic benchmark, and this doc trims that down into a small weekend-scale project focused on clean trend charts across models.

## Question

Two things I want to see on simple charts:

1. How well different models perform at turning messy business files into operating decisions, ordered across model tiers or release dates.
2. Whether having a model build a structured business model (entities, relationships, discovered facts) before operating actually beats giving it the raw messy files directly.

## Design

### The simulated cafe

A small deterministic Python simulator for one cafe over a fixed day horizon, using a seeded RNG so every model faces the exact same demand and events.

Three mechanics:

- Inventory and suppliers: stock decays or runs out, orders have lead times and unit costs.
- Pricing and demand: customers buy more at lower prices up to a choke price, with weekday and weekend patterns.
- Staffing: baristas cost daily wages and cap how many orders the cafe can serve.

Cash and stock conservation assertions run every day so broken policies cannot create free money or negative inventory.

### Messy inputs and planted issues

Each cafe scenario gives the model a small folder of messy files: POS sales CSV, inventory sheet, supplier emails, staff notes, and an outdated handbook alongside a newer one.

Each scenario plants a handful of concrete operational problems with clear fixes, such as a supplier listed under two names who always delivers late, a stale price list, or weekend understaffing mentioned only in staff notes. A simple ask_staff tool backed by a tiny JSON fact sheet lets the model ask a few follow-up questions if needed.

### Two modes to compare

- Ontology mode: the model first reads the messy files and outputs a clean JSON/SQLite model of entities, links, and discovered facts. Then an operator policy uses only that model to run the cafe.
- Raw mode: the model reads the messy files directly and writes the operating policy without the ontology step.

Operating policies are plain Python functions over a fixed action API (order, set_price, set_staff) executed inside the simulator with no LLM calls during the daily loop.

### Scoring and charts

Every run is scored on total profit normalized between two fixed reference lines:

- 0%: status-quo cafe policy (keeps current messy habits)
- 100%: hand-written reference policy using the true cafe parameters

A charting script outputs simple PNG charts from saved JSON run logs:

1. Model trend chart: normalized score across models from older or smaller models up to current frontier models.
2. Ontology vs raw chart: grouped bars showing whether building an ontology helped or hurt each model.
3. Daily profit curve: cumulative profit over the simulated days for each model against status-quo and the reference policy.

## What is planned

1. Build the cafe simulator with invariants, status-quo policy, and hand-written reference policy.
2. Create a few messy cafe scenarios with planted issues and a tiny staff Q&A fact sheet.
3. Build the runner that lets any LLM run in ontology mode or raw mode and logs scores to JSON.
4. Add a charting script that plots the model trend, ontology vs raw comparison, and daily profit curves.
5. Run a handful of models across tiers and inspect the charts.

## Out of scope

- Multi-sector procedural world generators
- LinkML compilers, custom YAML DSLs, or OR-Tools MILP oracles
- Inspect framework integration, dual-phase ablations, or human baselines
- Novelty claims or academic publication rigor
