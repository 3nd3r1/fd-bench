# fd-bench

A small, expandable, formally verifiable benchmark for measuring how much operational value LLM models can extract in forward-deployed work: turning messy business sources into an ontology and operating a constrained business against a mathematically optimal reference.

Status: planning. Nothing is built yet. Earlier exploration notes live in research/.

## Goal

Measure the real value an FDE extracts, not a rigid SQL schema quiz. A model reads messy business data, builds its own structured business model (ontology), and operates the business under hard real-world constraints.

Simple trend charts track two questions across models:

1. What share of provably optimal business value do models capture as models improve over time or across tiers?
2. Does building an explicit ontology before operating beat working directly from raw messy files?

## Architecture

The codebase splits into a small generic core and pluggable domain packs so new industries can be added without rewriting the harness or charts.

### Generic core (engine/)

- World protocol: defines entities, discrete orders or jobs, state transitions, actions, and hard formal invariants.
- Messy source projector: takes a clean ground-truth world and deterministically generates messy business files (ERP CSVs with duplicate or renamed IDs, stale sheets, email threads, conflicting old and new SOPs) plus a small JSON-backed ask_staff tool.
- Formal verifier: checks conservation laws, capacity limits, expiry, and compliance rules on every simulated step. Any violation fails or incurs an exact contract penalty.
- Exact reference solver: uses scipy.optimize.milp on the true discrete world to compute a mathematically provable 100% optimal value ceiling.
- Runner and charts: evaluates models under identical prompts and limits in ontology mode vs raw mode, logs JSON results, and generates PNG trend charts.

### Pluggable domains (domains/)

Each domain is a self-contained folder implementing the world protocol, messy projection templates, formal invariants, status-quo policy, and exact MILP solver.

Domain 1 is cold-chain and light manufacturing fulfillment (domains/coldchain/):

- Multi-hop entity graph: customer orders, products, bills of materials, components, qualified suppliers, warehouse lots, and shipments.
- Hard verifiable constraints: part and lot conservation, lot expiry dates, cold-chain and supplier certification rules, minimum order quantities, warehouse capacity, and SLA deadlines.
- Hidden operational issues in messy sources: duplicate supplier IDs hiding late lead times in emails, quarantined or expiring lots, an uncertified backup vendor, and superseded SOP rules.

Future domain packs that fit the same engine include fleet maintenance dispatch, shop-floor scheduling, and hospital logistics.

## Two modes and scoring

- Ontology mode: the model first turns the messy sources into whatever clean structured business model (entities, links, constraints, discovered facts) it chooses. A second step writes an operating policy using only that model and the action API, with no access to the raw messy files.
- Raw mode: the model reads the messy files directly and writes the operating policy without the ontology step.

Operating policies are plain Python functions over a typed action API run deterministically inside the simulator with no LLM calls during execution.

Every run is scored on total business value (margin minus SLA and compliance penalties) normalized between two exact bounds:

- 0%: status-quo operating policy
- 100%: provably optimal MILP solution using true world parameters

Any score above 100% flags an engine or constraint bug. No LLM judge is used anywhere in scoring.

## Charts

A charting script reads saved JSON run logs and produces three PNG charts:

1. Model trend: normalized share of optimal value across models, ordered by release date or capability tier.
2. Ontology vs raw: grouped bars comparing ontology mode against raw mode for each model.
3. Cumulative value trace: step-by-step net value and constraint violations over the horizon against status-quo and the exact MILP optimum.

## What is planned

1. Build the generic engine/ core: world protocol, deterministic simulation loop, formal invariant checker, and messy source projector.
2. Build Domain 1 (domains/coldchain/) with messy scenarios, planted issues, status-quo baseline, and exact scipy MILP reference solver.
3. Build the benchmark runner for ontology mode and raw mode with restricted policy execution and JSON logging.
4. Add the charting script for model trends, ontology vs raw comparison, and cumulative value traces.

## Out of scope

- Rigid schema-matching or SQL quiz grading of the agent ontology
- Fuzzy economic curves (arbitrary demand elasticity) or LLM-as-judge scoring
- LinkML compilers, custom YAML DSLs, Inspect framework, and human baselines
- Multi-sector procedural world generation in v1 (add concrete domain packs as needed)
