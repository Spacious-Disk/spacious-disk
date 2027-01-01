---
title: "Security Report - 0000027-saved-scans"
summary: "Security review of saved scans."
status: "active"
version: "0.25.0"
---
# Security Report - 0000027-saved-scans

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A file on disk holds the names of large files and of skipped folders | `src/spacious/Model/SavedScan.swift` | Low | The folder has the mode 0700, each file has the mode 0600, and a setting turns the store off |
| A damaged file could break the app | `src/spacious/Model/SavedScan.swift` | Low | The app checks the version, the path, and each parent before it uses the file |

## Areas reviewed

- **Injection points:** the app reads only its own files and checks them.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** a digest of the path names each file.
- **Dependency risk:** none added.
- **Data exposure:** the file stays on this Mac, and only the user account can read it.

## Risk register

- R-001: closed. `permissions` checks the modes.
- R-002: open. The window shows the date of the scan.
- R-003: closed. The save reads the tree in 35 ms and writes off the main actor.
