# fd-bench

Small, expandable, formally verifiable benchmark measuring how much operational value LLM models extract in forward-deployed work (messy sources to ontology to constrained operations), with trend charts across models. See [PROJECT.md](PROJECT.md) for the design.

## Layout

- `PROJECT.md` — single source of truth for project scope and design
- `engine/` — generic world protocol, messy-source projector, formal invariant verifier, runner, and charts *(planned)*
- `domains/` — pluggable domain packs implementing worlds, invariants, and exact MILP solvers, starting with `domains/coldchain/` *(planned)*
- `research/` — earlier background notes on prior art, methodology, feasibility, and red-teaming
- `backlog/` — Backlog.md board (manage via `backlog` CLI only)
- `tools/bin/backlog` — pinned Backlog.md CLI wrapper (`backlog.md@1.55.3`)
- `shell.nix`, `.envrc`, `Makefile` — Nix devShell, direnv config, and check targets

## Rules

- Pure Python stack (`scipy.optimize.milp` for exact reference optima); deterministic seeded simulation and no live web access during runs.
- Keep `engine/` domain-agnostic so new industries drop into `domains/` without changing the harness or charts.
- Score operational value between status-quo (`0%`) and the provably optimal MILP solution (`100%`), with hard step-level conservation and compliance invariants and zero LLM judges. Flag any score above `100%` as an engine bug.
- Keep prompt, tool, and context limits identical across evaluated models; in ontology mode, strip raw-source access during policy generation.
- **Parked / out of scope:** rigid SQL schema-quiz grading, fuzzy demand-elasticity curves, LinkML, custom YAML DSLs, Inspect integration, and human baselines.

## Tests

Run all checks inside the Nix shell:

```sh
nix-shell --run "make check"
```

Keep unit, invariant, and MILP solver tests deterministic (fixed seeds) and offline (no external API calls).

<!-- BACKLOG.MD GUIDELINES START -->
<!-- backlog.md-instructions-version: 1.55.3 -->
<CRITICAL_INSTRUCTION>

## Backlog.md Workflow

This project uses Backlog.md for task and project management.

**At the beginning of each conversation in this project, run `backlog instructions overview` before answering or taking action. Re-read it only if you have not read it yet in the current conversation.**

Use the overview to decide whether to search, read, create, or update Backlog tasks.

Before task lifecycle actions, read the matching detailed guide:
- `backlog instructions task-creation` before creating or splitting tasks
- `backlog instructions task-execution` before planning, changing status or assignee, adding a plan or implementation notes, or implementing task work
- `backlog instructions task-finalization` before checking acceptance criteria, writing final summaries, or moving tasks to terminal statuses

Use `backlog <command> --help` before running unfamiliar commands. Help shows options, fields, and examples.

Do not edit Backlog task, draft, document, decision, or milestone markdown files directly. Use the `backlog` CLI so metadata, relationships, and history stay consistent.

</CRITICAL_INSTRUCTION>
<!-- BACKLOG.MD GUIDELINES END -->
