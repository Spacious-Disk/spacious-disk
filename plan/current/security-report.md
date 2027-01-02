---
title: "Security Report - 0000033-details-tree"
summary: "Security review of the details tree."
status: "active"
version: "0.31.0"
---
# Security Report - 0000033-details-tree

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The table offers the same commands as the list, and a move to the Trash still asks first | `src/spacious/Views/DetailsView.swift` | Low | None needed |

## Areas reviewed

- **Injection points:** the view draws names as plain text.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** each path comes from the scan.
- **Dependency risk:** none added.
- **Data exposure:** names stay on the screen.

## Risk register

- R-001: closed. Each level sorts only when the table asks for it.
