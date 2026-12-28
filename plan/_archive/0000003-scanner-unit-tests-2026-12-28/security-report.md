---
title: "Security Report - 0000003-scanner-unit-tests"
summary: "Security review of the unit tests and the CI job."
status: "active"
version: "0.3.0"
---
# Security Report - 0000003-scanner-unit-tests

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app has no sandbox, so it can trash any file that the user can | `src/spacious/component.yml` | Low | Accepted. The app moves items to the Trash only, and it asks first by default. |

## Areas reviewed

- **Injection points:** the workflow runs fixed commands and uses no pull request text.
- **Credential handling:** the workflow has read access only and does not keep its token.
- **Path traversal:** each test writes inside its own temporary folder.
- **Dependency risk:** the workflow pins the checkout action to a commit. The app adds no package.
- **Data exposure:** none.

## Risk register

- R-001: a search finds no `trashItem` call and no home folder in the tests.
- R-002: stays open until the pull request run ends.
- R-003: stays open. The agent holds the merge until it can read the email setting.
