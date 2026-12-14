---
id: TASK-3
title: Build LLM benchmark runner for ontology mode and raw mode
status: To Do
assignee: []
created_date: '2026-12-14T09:08:00Z'
updated_date: '2026-12-14T09:27:00Z'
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
To measure both FDE value extracted across models and whether building a free-form ontology beats raw files, we need a domain-agnostic runner with strict raw-source isolation in ontology mode.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Runner executes any model across any domains/ pack in ontology mode (builds free-form structured business model first, then writes policy without raw-file access) and raw mode (writes policy directly from messy files)
- [ ] #2 Generated Python operating policies execute against the domain typed action API in a restricted harness with timeouts and zero LLM calls during simulation
- [ ] #3 Each run writes structured JSON logs with model, mode, domain, scenario, step-by-step value and violation traces, normalized score (0-100%), and token/cost metadata; scores above 100% raise an error
- [ ] #4 Offline tests verify both modes end to end with a mocked LLM client via `make check`
<!-- AC:END -->
