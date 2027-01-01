---
title: "Security Report - 0000024-trash-size"
summary: "Security review of the size of the Trash."
status: "active"
version: "0.22.0"
---
# Security Report - 0000024-trash-size

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app reads the Trash folder when the user returns to the app | `src/spacious/Model/ScanModel.swift` | Low | It reads names and sizes only after a scan has found a Trash or the user has moved an item |

## Areas reviewed

- **Injection points:** the change takes no input.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the path of the Trash is fixed.
- **Dependency risk:** none added.
- **Data exposure:** the names stay in memory on this Mac.

## Risk register

- R-001: closed. The read runs off the main actor.
