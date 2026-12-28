---
title: "Security Report - 0000004-verification-checklist"
summary: "Security review of the checklist run."
status: "active"
version: "0.4.0"
---
# Security Report - 0000004-verification-checklist

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A caller could pass a move function that deletes files | `src/spacious/Model/ScanModel.swift` | Low | Accepted. The app always uses the default, which calls `trashItem`. |
| The app has no sandbox, so it can trash any file that the user can | `src/spacious/component.yml` | Low | Accepted. The app moves items to the Trash only, and it asks first by default. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** each test writes inside its own temporary folder.
- **Dependency risk:** none added.
- **Data exposure:** none.

## Risk register

- R-001: each `ScanModel` in the tests gets its own move function.
- R-002: the suite holds no timing target.
