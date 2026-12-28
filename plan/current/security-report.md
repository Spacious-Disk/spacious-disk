---
title: "Security Report - 0000010-smart-suggestions"
summary: "Security review of the suggestions view."
status: "active"
version: "0.10.0"
---
# Security Report - 0000010-smart-suggestions

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A user could remove the only copy of a backup | `src/spacious/Model/Suggestions.swift` | Low | A note warns the user, and the item goes to the Trash. ADR-0013 records it. |
| An app could keep work in its cache | `src/spacious/Model/Suggestions.swift` | Low | The rules leave out JetBrains IDEs and Android Studio, and the note asks the user to check. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the paths come from the scan and from fixed names in the home folder.
- **Dependency risk:** none added.
- **Data exposure:** the results stay in memory.

## Risk register

- R-001: a note warns the user, and the app selects nothing.
- R-002: the search runs off the main thread. The agent did not time it.
