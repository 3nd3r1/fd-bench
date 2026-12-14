---
id: TASK-3
title: Build LLM benchmark runner for ontology mode and raw mode
status: To Do
assignee: []
created_date: '2026-12-14T09:08:00Z'
labels: []
milestone: m-0
dependencies:
  - TASK-1
  - TASK-2
documentation:
  - PROJECT.md
priority: high
type: feature
ordinal: 30
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
To measure both model progress on FDE work and whether building an ontology helps, we need a reproducible runner that evaluates any model in both modes under identical limits and writes structured logs.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Runner supports ontology mode (builds JSON/SQLite model first, then writes operating policy using only that model) and raw mode (writes policy directly from messy files)
- [ ] #2 Generated Python policies execute against the fixed action API (`order`, `set_price`, `set_staff`) inside a restricted harness with timeouts
- [ ] #3 Each run writes structured JSON logs with model name, mode, scenario, daily profit series, total profit, normalized score, and token/cost metadata
- [ ] #4 Offline tests verify both modes end to end with a mocked LLM client via `make check`
<!-- AC:END -->
