---
title: "Security Report - 0000022-reuse-scan"
summary: "Security review of shared scan results."
status: "active"
version: "0.20.0"
---
# Security Report - 0000022-reuse-scan

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A removal in one location changes the results of another | `src/spacious/Model/ScanModel.swift` | Low | The app removes the same file from both, and tests cover both directions |

## Areas reviewed

- **Injection points:** the change takes no input.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** each path comes from a finished scan.
- **Dependency risk:** none added.
- **Data exposure:** the results stay in memory on this Mac.

## Risk register

- R-001: closed. Tests check the sizes after a removal from both sides.
- R-002: closed. `skipped` checks that the location asks for its own scan.
