---
title: "Security Report - 0000002-component-docs"
summary: "Security review of the component docs."
status: "active"
version: "0.2.0"
---
# Security Report - 0000002-component-docs

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app has no sandbox, so it can trash any file that the user can | `src/spacious/component.yml` | Low | Accepted. The app moves items to the Trash only, and it asks first by default. |
| The bundle has an ad-hoc signature | `scripts/make-app.sh` | Low | Accepted. The human owns Developer ID signing. |

## Areas reviewed

- **Injection points:** `make-app.sh` reads the version from a tracked file and quotes it. It stops when the version is empty.
- **Credential handling:** the diff holds no secret and no personal address.
- **Path traversal:** the diff adds no file access to the app.
- **Dependency risk:** none added.
- **Data exposure:** the docs name preference keys and no user data.

## Risk register

- R-001: the doc manifest lists the source paths that require an update.
- R-002: the `exclude` list removes the warning.
- R-003: stays open until the agent checks the author of the merge commit.
