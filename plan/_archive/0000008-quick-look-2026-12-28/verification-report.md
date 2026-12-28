---
title: "Verification Report - 0000008-quick-look"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.8.0"
---
# Verification Report - 0000008-quick-look

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Program that sends key presses to the real views | verified | The panel opened on the selected file, and a second press closed it, in both views |
| REQ-001 AC-2 | The same program and `swift test` | verified | The panel moved to the newly selected file. A test covers the empty selection. |
| REQ-001 AC-3 | The same program on a temporary file | verified | macOS reported a visible Quick Look panel |
| REQ-002 AC-1 | Read of the source | verified | Both menus set the same state as the spacebar |

## Limits of the evidence

- The program built the views in its own window. Nobody has pressed the spacebar in the app itself.
- Nobody has opened the menu item.
- No committed test drives the panel, because it needs a screen.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. This feature adds one, for the spacebar.
