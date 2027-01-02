---
title: "Security Report - 0000030-statistics"
summary: "Security review of the statistics."
status: "active"
version: "0.28.0"
---
# Security Report - 0000030-statistics

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A saved scan also holds the extensions of the files | `src/spacious/Model/SavedScan.swift` | Low | The file keeps its mode `0600`, and the setting turns it off |

## Areas reviewed

- **Injection points:** the view draws extensions as plain text.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** no path comes from the user.
- **Dependency risk:** none added.
- **Data exposure:** the saved scan stays on this Mac.

## Risk register

- R-001: closed. Eight scans of a system folder took 3.24 s on average with the tally and 3.38 s without it.
