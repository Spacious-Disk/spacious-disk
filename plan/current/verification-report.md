---
title: "Verification Report - 0000002-component-docs"
summary: "What the agent ran for each criterion and what it saw."
status: "active"
version: "0.2.0"
---
# Verification Report - 0000002-component-docs

The agent ran a clean clone of the branch, a doc check script, and the bundle script. The doc check compares the docs with the Swift source.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Doc check on the manifest fields | verified | All 19 template fields exist, with no placeholder |
| REQ-001 AC-2 | `product-version.mjs` | verified | It printed 0.2.0 under the new policy |
| REQ-001 AC-3 | `swift build` in a clean clone | verified | Exit 0 with no warning. The build before the `exclude` list warned about two files. |
| REQ-002 AC-1 | Doc check on the data contract | verified | 6 of 6 keys and defaults match `AppSettings.swift` and the views |
| REQ-002 AC-2 | Doc check on the architecture page | verified | The source holds all 26 names |

## Extra check

`make-app.sh` now reads the version from the manifest. The built bundle reports 0.2.0, and `codesign --verify` accepts it.

## Open for the human

This feature changes no screen. The visual checks from 0000001-build-and-run stay open.
