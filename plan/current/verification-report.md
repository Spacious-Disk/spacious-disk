---
title: "Verification Report - 0000005-app-project-and-icon"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.5.0"
---
# Verification Report - 0000005-app-project-and-icon

The agent ran `swift test` and `make-app.sh` in a clean clone of the branch. It then read the built bundle.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Script that reads each image | verified | 10 of 10 slots hold an image of the right size |
| REQ-001 AC-2 | Read of the built bundle | verified | `AppIcon.icns` and `Assets.car` exist, and `Info.plist` names `AppIcon` |
| REQ-002 AC-1 | `make-app.sh`, then `plutil`, `codesign`, and `lipo` | verified | 15 of 15 facts match, among them the ID, version 0.5.0, and macOS 15.0 |
| REQ-002 AC-2 | `swift test` | verified | 29 of 29 tests pass with no compiler warning |
| REQ-002 AC-3 | The macOS job | not-verifiable | The job runs only on a pull request. The merge waits for it. |

The bundle also opened as a foreground app with one 1180 by 760 window. That run came before the last change to the version setting.

## Limits of the evidence

- Nobody has looked at the icon in Finder or the Dock.
- The agent built for Intel but ran the app on Apple silicon only.
- On this Mac, `xcodebuild` prints notices about old simulator software. They don't affect the build.

## Open for the human

`HANDOFF.md` section 8 lists the open checks. This feature adds one, for the icon.
