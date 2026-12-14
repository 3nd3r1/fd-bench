---
id: TASK-2
title: Create messy cafe scenarios and staff Q&A fact sheet
status: To Do
assignee: []
created_date: '2026-12-14T09:08:00Z'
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
Models need realistic messy business files with hidden operational issues so discovery and ontology modeling directly affect simulator profit.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 At least 3 cafe scenarios ship as messy file folders containing POS CSV, inventory CSV, supplier emails, staff notes, and conflicting old/new handbook docs
- [ ] #2 Each scenario plants concrete operational problems matching simulator ground truth (duplicate supplier name, hidden lead-time delay, stale prices, staffing mismatch)
- [ ] #3 Simple `ask_staff` helper answers from a structured JSON fact sheet with deterministic offline tests
- [ ] #4 Scenario validation tests pass via `make check`
<!-- AC:END -->
