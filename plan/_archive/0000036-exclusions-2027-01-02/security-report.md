---
title: "Security Report - 0000036-exclusions"
summary: "Security review of the exclusions."
status: "active"
version: "0.34.0"
---
# Security Report - 0000036-exclusions

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A rule can hide a large folder | `src/spacious/Settings/ExclusionSettings.swift` | Low | Each result shows how many items the scan left out |

## Areas reviewed

- **Injection points:** `fnmatch` gets escaped brackets and backslashes, and the app never runs a rule as a command.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** a path rule only keeps a folder out of a scan.
- **Dependency risk:** none added.
- **Data exposure:** the rules stay in the preferences of the user.

## Risk register

- R-001: closed. The notice shows after each scan and after a restart.
