---
title: "Security Report - 0000009-hard-link-dedup"
summary: "Security review of the hard link count."
status: "active"
version: "0.9.0"
---
# Security Report - 0000009-hard-link-dedup

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The scan calls `lstat` on a path that another process can change | `src/spacious/Model/DiskScanner.swift` | Low | Accepted. The call reads file numbers only, and an error falls back to a normal count. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the scan uses only paths that macOS listed.
- **Dependency risk:** none added.
- **Data exposure:** none.

## Risk register

- R-001: a lock guards the register, and a test uses 200 names.
- R-002: the scan is 8.6% slower, inside the limit of 10%.
