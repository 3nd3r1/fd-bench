---
id: TASK-2
title: Implement coldchain domain pack with messy scenarios and exact MILP oracle
status: To Do
assignee: []
created_date: '2026-12-14T09:08:00Z'
updated_date: '2026-12-14T09:27:00Z'
labels: []
milestone: m-0
dependencies:
  - TASK-1
documentation:
  - PROJECT.md
priority: high
type: feature
ordinal: 20
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Domain 1 replaces toy cafe heuristics with real FDE-style multi-hop fulfillment constraints where missed entity relationships cause provable failures and scipy MILP provides an exact 100% value ceiling.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 domains/coldchain/ models orders, products, BOMs, components, qualified suppliers, expiring warehouse lots, and SLA deadlines using the engine/ protocol
- [ ] #2 At least 3 scenarios plant concrete issues in projected messy files (duplicate supplier IDs, email lead-time delays, quarantined or expiring lots, uncertified backup vendor, superseded SOPs)
- [ ] #3 Status-quo policy (0%) and exact scipy.optimize.milp solver (100%) run cleanly on every scenario with MILP strictly outperforming status-quo and passing all formal invariants
- [ ] #4 Offline domain and solver tests pass via `make check`
<!-- AC:END -->
