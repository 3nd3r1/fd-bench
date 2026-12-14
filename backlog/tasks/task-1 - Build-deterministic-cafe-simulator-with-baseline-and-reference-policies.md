---
id: TASK-1
title: Build deterministic cafe simulator with baseline and reference policies
status: To Do
assignee: []
created_date: '2026-12-14T09:08:00Z'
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
We need a small, exploit-resistant cafe simulator so every model faces identical daily demand and can be scored on a 0% to 100% scale between status-quo habits and a good reference operator.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Deterministic seeded daily simulation models inventory and suppliers, price-sensitive demand with a choke price, and barista staffing capacity
- [ ] #2 Daily invariants reject negative stock, invalid orders, and unbounded pricing exploits
- [ ] #3 Status-quo policy (0%) and hand-written reference policy (100%) run end to end with reference beating status-quo
- [ ] #4 Offline pytest suite passes via `make check`
<!-- AC:END -->
