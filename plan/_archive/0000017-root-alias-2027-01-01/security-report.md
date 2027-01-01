---
title: "Security Report - 0000017-root-alias"
summary: "Security review of the startup disk total."
status: "active"
version: "0.15.0"
---
# Security Report - 0000017-root-alias

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The check follows no link and opens no file | `src/spacious/Model/DiskScanner.swift` | Low | Accepted. It reads the file number only. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the check compares paths that the scan already has.
- **Dependency risk:** none added.
- **Data exposure:** none.

## Risk register

- R-001: the check compares file numbers, so a new name for the top folder matches too.
