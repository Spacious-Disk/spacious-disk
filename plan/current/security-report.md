---
title: "Security Report - 0000038-space-alert"
summary: "Security review of the space alert."
status: "active"
version: "0.36.0"
---
# Security Report - 0000038-space-alert

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A notification shows the name of a disk on the lock screen | `src/spacious/Model/SpaceAlert.swift` | Low | It starts off, and macOS asks the user first |

## Areas reviewed

- **Injection points:** the name of a disk goes into plain text only.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the change opens no file.
- **Dependency risk:** none added.
- **Data exposure:** the notification stays on this Mac.

## Risk register

- R-001: closed. **Hide** removes the notice, and the limit can be **Never**.
