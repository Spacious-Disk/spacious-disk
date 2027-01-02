---
title: "Security Report - 0000029-treemap"
summary: "Security review of the treemap."
status: "active"
version: "0.27.0"
---
# Security Report - 0000029-treemap

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The view offers the same commands as the list, and a move to the Trash still asks first | `src/spacious/Views/TreemapView.swift` | Low | None needed |

## Areas reviewed

- **Injection points:** the view draws names as plain text.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** each path comes from the scan.
- **Dependency risk:** none added.
- **Data exposure:** names stay on the screen.

## Risk register

- R-001: closed. The layout of 913 areas took 2 ms.
