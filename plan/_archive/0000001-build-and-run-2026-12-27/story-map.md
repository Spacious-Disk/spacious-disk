---
title: "Story Map - 0000001-build-and-run"
summary: "The steps from source code to a running app, with the requirement for each."
---
# Story Map - 0000001-build-and-run

## Backbone

| Activity | Step | Story | Requirement |
|----------|------|-------|-------------|
| Get the app | Build the package | US-001 | REQ-001 |
| Get the app | Build the bundle | US-001 | REQ-001 |
| Use the app | Launch the bundle | US-001 | REQ-001 |
| Use the app | Scan a folder | US-001 | REQ-001 |
| Use the app | Read the app name | US-002 | REQ-002 |
| Contribute | Read the licence | US-003 | REQ-003 |
| Contribute | Pass the prose check | US-003 | REQ-003 |
| Contribute | Run a Swift build in CI | none | gap: out of scope |

## Gaps

- Run a Swift build in CI: feature 0000003 adds it with the unit tests.
