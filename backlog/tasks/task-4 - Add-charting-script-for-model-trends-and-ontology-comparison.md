---
id: TASK-4
title: Add charting script for model trends and ontology comparison
status: To Do
assignee: []
created_date: '2026-12-14T09:08:00Z'
updated_date: '2026-12-14T09:27:00Z'
labels: []
milestone: m-0
dependencies:
  - TASK-3
documentation:
  - PROJECT.md
priority: medium
type: feature
ordinal: 40
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
We need simple visual charts from saved JSON logs showing model progress on FDE value extraction and ontology vs raw performance across domains.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Script reads saved JSON run logs and generates PNG charts for model trend scores, ontology vs raw grouped comparison, and cumulative value and violation traces
- [ ] #2 Charts clearly show status-quo (0%) and exact MILP optimum (100%) reference lines
- [ ] #3 Chart generation runs offline against fixture logs and is tested in `make check`
<!-- AC:END -->
