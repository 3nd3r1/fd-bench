# fd-bench

Benchmark measuring how much of the technical loop of forward-deployed work LLM agents can automate — mapping messy business sources into an ontology with actions and operating workflows in a simulator. See [PROJECT.md](PROJECT.md) for the full design and open questions.

## Layout

- `PROJECT.md` — single source of truth for project goals, MVP design, risks, and open questions
- `research/` — prior art, methodology, feasibility, and red-team reports
- `backlog/` — Backlog.md board (manage via `backlog` CLI only)
- `tools/bin/backlog` — pinned Backlog.md CLI wrapper (`backlog.md@1.55.3`)
- `shell.nix`, `.envrc`, `Makefile` — Nix devShell, direnv config, and check targets

## Rules

- Python stack on Inspect, with deterministic seeded simulation (common random numbers across policies) and no live web access during runs.
- Keep context-window and harness settings identical across evaluated models.
- Score every benchmark run against status-quo baseline and oracle bounds; flag any score above `1.0` as an exploit.
- Gate releases on the trivial-agent suite (do-nothing, random actions, raw-data dump, and red-team exploiter) plus cash/stock conservation invariants.
- **Parked / out of scope (MVP):** multi-location chains, manufacturing/compliance sectors, held-out test sectors, and full Phase 5 rollout dynamics beyond a single supplier-change stub.

## Tests

Run all checks inside the Nix shell:

```sh
nix-shell --run "make check"
```

Keep unit and simulator tests deterministic (fixed seeds) and offline (no external API calls).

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
