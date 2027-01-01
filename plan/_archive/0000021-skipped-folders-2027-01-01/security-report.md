---
title: "Security Report - 0000021-skipped-folders"
summary: "Security review of the list of skipped folders."
status: "active"
version: "0.19.0"
---
# Security Report - 0000021-skipped-folders

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The results hold the paths of closed folders | `src/spacious/Model/DiskScanner.swift` | Low | The paths stay in memory, and the scan already showed them as it ran |

## Areas reviewed

- **Injection points:** the app shows each path as plain text.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** each path comes from the scan.
- **Dependency risk:** none added.
- **Data exposure:** the paths stay in memory on this Mac.

## Risk register

- R-001: closed. The list stops at 5,000 paths.
