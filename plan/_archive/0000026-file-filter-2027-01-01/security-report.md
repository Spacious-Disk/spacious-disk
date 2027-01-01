---
title: "Security Report - 0000026-file-filter"
summary: "Security review of the file filter."
status: "active"
version: "0.24.0"
---
# Security Report - 0000026-file-filter

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A command could reach a file that the filter hides | `src/spacious/Views/LargestFilesView.swift` | Low | Every command reads the selection through the filter, and a test covers the rule |

## Areas reviewed

- **Injection points:** the app compares the text with names and never runs it.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** each path comes from the scan.
- **Dependency risk:** none added.
- **Data exposure:** the text stays in memory.

## Risk register

- R-001: closed. The bar shows how many files the filter covers.
