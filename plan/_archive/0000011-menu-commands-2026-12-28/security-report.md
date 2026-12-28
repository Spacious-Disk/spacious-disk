---
title: "Security Report - 0000011-menu-commands"
summary: "Security review of the menu commands."
status: "active"
version: "0.11.0"
---
# Security Report - 0000011-menu-commands

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| `⌘⌫` works in the whole window and not only in the list | `src/spacious/Views/MenuCommands.swift` | Low | Accepted. The command needs a selection, asks first by default, and uses the Trash. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the menu uses only items that the user selected.
- **Dependency risk:** none added.
- **Data exposure:** none.

## Risk register

- R-001: each shortcut has one owner, the menu.
