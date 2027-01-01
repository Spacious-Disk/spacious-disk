---
title: "Security Report - 0000020-disk-first"
summary: "Security review of the disk-first change."
status: "active"
version: "0.18.0"
---
# Security Report - 0000020-disk-first

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app reads the name of one more disk property | `src/spacious/Model/ScanModel.swift` | Low | The app shows the name and stores it nowhere |

## Areas reviewed

- **Injection points:** the change takes no input.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** no path comes from the user.
- **Dependency risk:** none added.
- **Data exposure:** the name of the disk stays on this Mac.

## Risk register

- R-001: open. Features 0000022 and 0000023 reduce the effect.
