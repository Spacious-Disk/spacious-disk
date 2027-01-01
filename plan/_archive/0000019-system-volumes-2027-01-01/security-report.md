---
title: "Security Report - 0000019-system-volumes"
summary: "Security review of the system volumes item."
status: "active"
version: "0.17.0"
---
# Security Report - 0000019-system-volumes

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app reads the list of mounted volumes and the size of each one | `src/spacious/Model/ScanModel.swift` | Low | Accepted. It opens no file and needs no extra access. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the paths come from macOS, and the app reads only the size of each volume.
- **Dependency risk:** none added.
- **Data exposure:** none.

## Risk register

- R-001: the app counts each volume once and leaves out the startup and data volumes. A test covers this.
