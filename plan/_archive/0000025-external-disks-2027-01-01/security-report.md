---
title: "Security Report - 0000025-external-disks"
summary: "Security review of external disks."
status: "active"
version: "0.23.0"
---
# Security Report - 0000025-external-disks

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app reads the names of connected disks | `src/spacious/Model/Disks.swift` | Low | The app shows the names and stores them nowhere |

## Areas reviewed

- **Injection points:** the app shows the name of a disk as plain text.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** each path comes from macOS.
- **Dependency risk:** none added.
- **Data exposure:** the names stay in memory on this Mac.

## Risk register

- R-001: closed. `goneDisk` checks that the results go.
