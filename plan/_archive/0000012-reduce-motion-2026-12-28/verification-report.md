---
title: "Verification Report - 0000012-reduce-motion"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.12.0"
---
# Verification Report - 0000012-reduce-motion

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | `swift test` | verified | Four cases pass: with the rule on and off, and for both ways to start an animation |
| REQ-001 AC-2 | Program that takes 16 pictures of the real welcome and results views | verified | All 16 match with the rule on. Without it, the pictures differ. |
| REQ-001 AC-3 | Read of the source | verified | Both window scenes call `followsReduceMotion()` |
| REQ-002 AC-1 | The same program on the welcome and scanning views | verified | All 16 pictures of each view match with the rule on |

## Limits of the evidence

- The program set the rule directly. Nobody has changed the system setting while the app runs.
- The pictures may miss a symbol effect, because macOS draws it in its own layer.
- No picture covers the slide between two folders. The rule test covers that kind of change.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. This feature adds one, for the system setting.
