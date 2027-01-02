---
title: "Verification Report - 0000039-review-fixes"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.37.0"
---
# Verification Report - 0000039-review-fixes

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 Collapsed row | A test opens a real table, selects a row, and closes its folder | verified | The selection is empty after the close |
| REQ-001 Partial move | A test moves three items, and the check refuses two | verified | The saved scan no longer holds the moved item |
| REQ-001 Removed folder | A test removes the parent of the open folder | verified | The view shows the top folder |
| REQ-002 Last pick | A test starts two loads at once | verified | The second pick shows |
| REQ-002 Rules | Tests on paths, accents, and a folded folder | verified | Each item stays out of the scan and the search |
| REQ-002 Reports | A test reads the PDF. The agent ran the command on `/etc` and on a closed system folder | verified | The PDF names all 30 large folders. The command follows the link, and exits 1 for the closed folder |

## Limits of the evidence

- No test covers the redraw of the treemap after a move to a scanned Trash.
- No test covers the focus of the search field, or the answer to the permission question.
- The agent drew the Changes view and the extension filter offscreen. Nobody has used them in the app.

## Open for the human

`HANDOFF.md` section 8 lists the open checks.
