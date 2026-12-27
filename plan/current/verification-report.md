# Verification Report - 0000001-build-and-run

The agent used Xcode 27.3 on macOS 27.2.1. It built the working tree and a clean clone, then opened the bundle with `open`. It stopped the app after the check.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 Build | `swift build` in a clean clone | verified | Exit 0, no errors and no warnings. `Package.swift:10` |
| REQ-001 AC-2 Launch | Open the bundle, then list its windows | verified | One process ran from the bundle, with one 1180 by 760 window on screen |
| REQ-001 AC-3 Scan | A scratch harness compiled with the app's own model files | verified | Four children, biggest first. The total was 925,696 bytes, the sum of the children |
| REQ-002 AC-1 Bundle metadata | Read `Info.plist` with `plutil` | verified | Both names and the ID match ADR-0003 |
| REQ-002 AC-2 Window title | Read the source | verified | `src/spacious/SpaciousApp.swift:10` |
| REQ-002 AC-3 Docs | Follow the build steps and search for old names | verified | No old path or bundle name remains |
| REQ-003 AC-1 Licence | Read the file | verified | `LICENSE:3` |
| REQ-003 AC-2 Prose check | Run `prose-check.mjs check` | verified | Exit 0 |

| NFR | Outcome | Evidence |
|-----|---------|----------|
| NFR-001 | verified | `minos` reads 15.0. No macOS 15 machine ran the app |
| NFR-002 | verified | 0 errors |

## Open for the human

- Look at the window in both themes. The agent saw that a window exists and did not judge how it looks.
- Run a scan from the app's own **Scan** button. The agent tested the scanner without the interface.
- Double-click the app in Finder. The agent opened it with `open`, which uses the same launch service.
