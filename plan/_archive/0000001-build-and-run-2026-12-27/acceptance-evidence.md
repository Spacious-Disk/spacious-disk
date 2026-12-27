# Acceptance Evidence - 0000001-build-and-run

**Decision:** accepted by the agent. All 8 criteria pass.

## Checks

- `swift build` and `make-app.sh` exit 0 in a clean clone, with no errors and no warnings.
- The pack suite passes: 282 passed, 0 failed, and 6 skipped.
- The prose and docs checks exit 0.
- No unit suite exists yet. Feature 0000003 adds it with a Swift CI job.
- Self-correction cycles in P3: 0.

## Security

No critical, high, or medium finding. Two low findings stand: the ad-hoc signature and the missing sandbox.

## Execution

- The bundle launched and showed one window.
- The scanner ranked four children of a temporary folder biggest first. The total matched their sum.
- `Info.plist` holds the new name and bundle ID.
- After launch, the title bar names the selected location, because `src/spacious/Views/ContentView.swift` sets `navigationTitle`.

## Open for the human

- Look at the window in both themes.
- Run a scan from the **Scan** button.
- Double-click the app in Finder.

## Search

No program was missing. The Command Line Tools lack the `SwiftUIMacros` plugin, so each build used the Xcode toolchain.

## Docs edit pass

One cycle changed `README.md`, ADR-0003, and `docs/manifest/README.md`. The final `prose-check.mjs` exit code was 0. The pass led to backlog entry 0000013.
