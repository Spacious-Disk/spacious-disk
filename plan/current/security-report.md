---
title: "Security Report - 0000031-scan-search"
summary: "Security review of the scan search."
status: "active"
version: "0.29.0"
---
# Security Report - 0000031-scan-search

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A slow regular expression can take a long time | `src/spacious/Model/ScanSearch.swift` | Low | The search runs off the main thread, and a new search cancels the old one between items |

## Areas reviewed

- **Injection points:** the user types a pattern, and `NSRegularExpression` refuses one that is not valid.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the search reads no file and builds no path from the text.
- **Dependency risk:** none added.
- **Data exposure:** names stay on the screen.

## Risk register

- R-001: closed. The agent timed searches over 204,841 items in a debug build.
- R-002: closed. `overlap` checks that a folder takes its items along.
