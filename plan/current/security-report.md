---
title: "Security Report - 0000032-duplicates"
summary: "Security review of the duplicates."
status: "active"
version: "0.30.0"
---
# Security Report - 0000032-duplicates

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The search reads the content of files for the first time | `src/spacious/Model/Duplicates.swift` | Medium | It starts only when the user asks, keeps digests in memory, and sends nothing anywhere |
| A file can change between the check and the move | `src/spacious/Model/ScanModel.swift` | Low | The check runs right before the move, and the Trash holds the file |

## Areas reviewed

- **Injection points:** file names reach no shell and no query.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** each path comes from the scan or from a folder inside it, and the search follows no symbolic link.
- **Dependency risk:** none added.
- **Data exposure:** digests stay in memory until the next scan.

## Risk register

- R-001: closed. `scope`, `leftOut`, and `changed` cover the limits.
- R-002: open. The search took 3.4 s for 800 MB. Nobody has timed it on a large home folder.
