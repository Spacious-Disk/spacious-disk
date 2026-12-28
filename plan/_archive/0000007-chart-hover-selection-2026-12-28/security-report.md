---
title: "Security Report - 0000007-chart-hover-selection"
summary: "Security review of the chart hover."
status: "active"
version: "0.7.0"
---
# Security Report - 0000007-chart-hover-selection

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app reads the pointer position | `src/spacious/Views/UsageChart.swift` | Low | Accepted. The app reads it inside its own chart only. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** no path comes from the user.
- **Dependency risk:** none added.
- **Data exposure:** none.

## Risk register

- R-001: the maths matches a rendered chart.
