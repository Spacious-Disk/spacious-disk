---
title: "Verification Report - 0000011-menu-commands"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.11.0"
---
# Verification Report - 0000011-menu-commands

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` and a program that reads the real menu | verified | The right commands are on before a scan and with results. A test covers the state during a scan. |
| REQ-001 AC-2 | The same program | not-verifiable | The keys for the three views worked. The program chose the other commands from the menu, because the locked screen gave it no focus. |
| REQ-001 AC-3 | Search of the source | verified | `MenuCommands.swift` owns each shortcut. Only Return stays on the welcome button. |
| REQ-002 AC-1 | The same program with a stand-in for the Trash | not-verifiable | The menu item asked first and moved nothing. Nobody has pressed `⌘⌫` itself. |
| REQ-002 AC-2 | The same program | verified | The command is grey with no selection and on with one |

## Limits of the evidence

- The program simulated the focus of its window, because the Mac had a locked screen.
- The program ran the views in a test window and not in the app itself.
- The program checked **Move to Trash** in the Folders view only.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. This feature adds one, for the menus. The check for `⌘⌫` stays open.
