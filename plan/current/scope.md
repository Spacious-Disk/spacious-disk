---
title: "Scope - 0000001-build-and-run"
summary: "What the first build includes and leaves out."
status: "active"
version: "0.1.0"
---
# Scope - 0000001-build-and-run

**Feature:** 0000001-build-and-run
**Version:** 0.1.0

## In Scope

- The source path in `Package.swift`
- The compile fix in `SettingsView.swift`
- The display name, the bundle ID, and the bundle version
- The MIT licence
- Correct build steps in `README.md` and `HANDOFF.md`
- A prose baseline

## Out of Scope

- New app features
- Changes to the architecture or the visual design
- Developer ID signing, which stays with the human

## Deferred

- The component manifest, to 0000002. It blocks a derived product version.
- Unit tests and a Swift CI job, to 0000003. CI cannot catch a Swift build failure until then.
- Scan speed and memory targets, to 0000004. They block no work here.
