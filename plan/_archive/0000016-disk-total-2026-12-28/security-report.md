---
title: "Security Report - 0000016-disk-total"
summary: "Security review of the disk total."
status: "active"
version: "0.14.0"
---
# Security Report - 0000016-disk-total

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The Unknown item has a made-up path that no file uses | `src/spacious/Model/FileNode.swift` | Low | Accepted. Each action checks `isItem` first. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** each action skips the Unknown item.
- **Dependency risk:** none added.
- **Data exposure:** none.

## Risk register

- R-001: the app shows no Unknown item if the found files exceed Used.
