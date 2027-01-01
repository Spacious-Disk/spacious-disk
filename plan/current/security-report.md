---
title: "Security Report - 0000023-scan-progress"
summary: "Security review of scan progress."
status: "active"
version: "0.21.0"
---
# Security Report - 0000023-scan-progress

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app reads the size of the disk once more | `src/spacious/Model/ScanModel.swift` | Low | The figures stay in memory |

## Areas reviewed

- **Injection points:** the change takes no input.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** no path comes from the user.
- **Dependency risk:** none added.
- **Data exposure:** the figures stay in memory on this Mac.

## Risk register

- R-001: open. The screen says "About", and the scan can end below 99%.
