---
id: TASK-1
title: >-
  Build generic simulation engine, formal invariant verifier, and messy source
  projector
status: To Do
assignee: []
created_date: '2026-12-14T09:08:00Z'
updated_date: '2026-12-14T09:27:00Z'
labels: []
milestone: m-0
dependencies: []
documentation:
  - PROJECT.md
priority: high
type: feature
ordinal: 10
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
We need a small, domain-agnostic engine/ core so multiple constrained business domains can plug in without rewriting simulation, verification, or messy-file generation.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Domain protocol defines discrete state, typed actions, step transitions, and formal invariants cleanly under engine/
- [ ] #2 Deterministic simulation loop enforces step-level conservation and compliance invariants and rejects invalid states or exploits
- [ ] #3 Messy source projector deterministically emits messy CSVs, emails, and conflicting SOPs from a clean ground-truth world alongside an ask_staff helper
- [ ] #4 Offline pytest suite passes via `make check`
<!-- AC:END -->
