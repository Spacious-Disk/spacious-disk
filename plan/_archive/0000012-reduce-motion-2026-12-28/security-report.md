---
title: "Security Report - 0000012-reduce-motion"
summary: "Security review of the Reduce Motion support."
status: "active"
version: "0.12.0"
---
# Security Report - 0000012-reduce-motion

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| None | not applicable | Low | The change reads one system setting and adds no input. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** none.
- **Dependency risk:** none added.
- **Data exposure:** none.

## Risk register

- R-001: the rule sits at the top of both windows.
