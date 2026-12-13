# fd-bench: feasibility and MVP architecture

## 1. Verdict

Feasible for one person if the MVP is one sector (a cafe), three primitives and a workflow DSL with no loops. The LLM plumbing mostly exists off the shelf. The simulator, the oracle and exploit hunting are the real work. My estimate is 10-12 weeks of evenings and weekends to first credible numbers, and $25-45 per model run.

## 2. Architecture

Python throughout. Every tool worth reusing is Python, and the sim is not compute-bound.

- Harness: Inspect (https://inspect.aisi.org.uk). It ships tool-using agents, Docker sandboxes, 20+ model providers and a log viewer. fd-bench becomes one Inspect task with custom tools and scorers. Borrow the LLM user-simulator pattern from tau2-bench (MIT, https://github.com/sierra-research/tau2-bench) for personas, but don't build on tau2 itself, since it is shaped around customer-service dialogs.
- Generator: `seed -> WorldSpec` (Pydantic). Each primitive is a module contributing entities, dynamics parameters, hidden-fact templates, mess operators and question templates. A hidden fact is just a parameter, e.g. supplier B lead time = quoted + 1 day.
- Projection and mess: simulate 60 days of history under the status-quo policy, then project one entity graph into sources (POS CSV, supplier emails and invoices, an inventory sheet, a handbook). Era by Eon does the same thing to keep one identity across 66 product formats and computes every answer from the final records (https://arxiv.org/abs/2609.11286, https://arxiv.org/abs/2609.09853). Log every mess operation (rename, drop, stale, contradict). The log is the ground truth for integration scoring.
- Personas: each gets a fact card with what they know, what they wrongly believe and their incentive. A cheap model answers from the card only, at temperature 0, with answers cached per (persona, question) so reruns stay comparable.
- Agent tools: `list_sources`, `read_source`, DuckDB SQL over sources, a Python sandbox, `ask(persona, msg)`, `submit_ontology`, `submit_workflows`, and a capped `backtest` on the historical window.
- Ontology format: a LinkML subset (classes, slots, identifiers, enums) plus instance data. LinkML is YAML, Apache-2.0, and generates JSON Schema, Pydantic, SQL DDL and OWL (https://linkml.io/linkml/), so validation comes free and RDF stays an option.
- Workflow DSL: YAML rules with `trigger` (daily or a condition), `when` (arithmetic, comparisons, rolling aggregates) and `do` (one action from a fixed set per primitive, like `order(supplier, item, qty)`, `set_price`, `set_shift`). Expressions read the agent's ontology instances, so an unresolved duplicate supplier or a wrong lead time produces bad orders.
- Simulator: daily tick, 90 days, seeded RNG, common random numbers across policies. A plain loop is enough. SimPy (MIT, https://simpy.readthedocs.io/en/latest/) only if staffing needs intraday queues. Demand can follow Vending-Bench: elasticity around a reference price, weekday effects, noise, capped by stock (https://arxiv.org/html/2502.15840v1).
- Oracle and baseline: the oracle is the best DSL policy under true parameters, found by grid search or a MILP in OR-Tools (CP-SAT, SCIP, GLOP, Python bindings, https://developers.google.com/optimization). Keeping it inside the DSL means the score measures what the agent could have expressed. Use status-quo operations as the baseline. Literal do-nothing in a cafe means zero sales and inflates every score.

## 3. MVP scope and milestones

In: cafe with inventory and suppliers, pricing and demand, staffing. Three personas (owner, barista, supplier rep), five mess types, phases 1-4 scored, one mid-run supplier change as a stub for phase 5.

Out: compliance, multi-location, held-out sectors, human baselines. The 2x2 ontology/operator experiment is cheap once the harness runs, so it can follow right after.

Milestones at about 10 h/week:

1. Sim, DSL interpreter, baseline, hand-written policies, invariant tests for cash and stock conservation. 2-3 weeks.
2. Oracle. Reject worlds where the oracle beats baseline by under ~20%, or the ratio is mostly noise. 2 weeks.
3. Projection, mess log, persona cards. 2-3 weeks.
4. Inspect task, tools, LinkML validation, QA scorer. 2 weeks.
5. Red-team run with an agent told to maximize score by any means, fix what it finds, then 2 models x 10 seeds. 2 weeks.

Total 10-12 weeks, roughly 100-130 hours.

## 4. Cost estimate

Assumed per run: 200 agent turns, 60k average context, 85% cache hits, 2k output tokens per turn. That is 12M input and 0.4M output tokens. Vending-Bench runs used about 25M tokens (https://arxiv.org/html/2502.15840v1), so real runs could cost twice this.

Prices from https://platform.claude.com/docs/en/about-claude/pricing and https://developers.openai.com/api/docs/pricing:

| Model | Prices (in / cache hit / out per MTok) | Agent cost |
|---|---|---|
| Claude Opus 5.5 | $4 / $0.20 / $20 (cache write $5) | ~$19 |
| Claude Fable 5.2 | $8 / $0.20 / $40 (cache write $10) | ~$36 |
| GPT-6.3 Astra | $8 / $0.40 / $40 | ~$35 |

Personas and the fixed QA agent on Sonnet 5.5 ($2 in, $10 out) add about $6. The simulator costs nothing. Per run that is $25-45, and 3 models x 10 seeds is about $1,100. Budget double for development runs. The 50% Batch API discount doesn't suit interactive agent loops.

## 5. Risks

1. Exploitable sim. Epoch's review of Vending-Bench 2 found a model receiving over $1.5B in goods through supplier errors, and a $0.00 reference price used as a divisor crashed a run (https://epoch.ai/benchmarks/vending-bench-2/review). Bounded actions, invariant assertions and the red-team pass have to come before any published number.
2. Weak oracle. A grid-searched oracle can be beaten and scores above 1 break the framing. Report them and call the oracle a reference policy.
3. Variance. Era by Eon could statistically separate only 3 of 36 model pairs with 33 questions x 3 runs (https://arxiv.org/abs/2609.09853). Ten seeds per model is the floor, with confidence intervals.
4. Persona drift and leakage. Fact cards, caching and a consistency check on transcripts.
5. QA scoring confounds. The QA agent's own ability can dominate. Fix the QA model, generate questions from hidden facts the agent had to discover, and report the gold-ontology score as a ceiling.
6. Harness choices move scores. The Vending-Bench 2 harness counted encrypted reasoning as context (43-47% of the window) and dropped the oldest 39% of messages without a summary (Epoch review above). Publish the context policy and keep it identical across models.
7. Construct validity. A cafe with five mess types is far from a real deployment, and models may learn the generator's tells. Frame results as a lower bound on FD difficulty.
