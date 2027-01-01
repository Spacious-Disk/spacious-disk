---
title: "Security Report - 0000018-scan-memory"
summary: "Security review of the lower memory use of scans."
status: "active"
version: "0.16.0"
---
# Security Report - 0000018-scan-memory

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app builds the path of a file from its folder and its name | `src/spacious/Model/FileNode.swift` | Low | Accepted. Both parts come from macOS, and a test checks odd names. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** a file name from macOS cannot hold a slash, so a built path stays in its folder.
- **Dependency risk:** none added.
- **Data exposure:** none.

## Risk register

- R-001: the path test covers odd names, and the removal tests pass.
- R-002: the limit is 700 bytes, and the test passed in every run on the final code.
