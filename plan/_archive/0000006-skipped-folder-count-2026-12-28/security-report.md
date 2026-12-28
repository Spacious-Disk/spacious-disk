---
title: "Security Report - 0000006-skipped-folder-count"
summary: "Security review of the skipped folder count."
status: "active"
version: "0.6.0"
---
# Security Report - 0000006-skipped-folder-count

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A move to the Trash leaves the count as it was | `src/spacious/Model/ScanModel.swift` | Low | Accepted in ADR-0009. The next full scan corrects it. |

## Areas reviewed

- **Injection points:** none added. The settings address is a fixed string.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** no new path comes from the user.
- **Dependency risk:** none added.
- **Data exposure:** the notice shows a number and no folder names.

## Risk register

- R-001: the notice says that some folders can stay closed.
