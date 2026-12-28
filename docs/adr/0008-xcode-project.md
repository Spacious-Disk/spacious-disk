---
title: "ADR 0008: Build the bundle from an Xcode project and keep the package"
summary: "An Xcode project builds the app bundle, and the Swift package keeps the tests."
status: "accepted"
component: "spacious"
version: "0.5.0"
---
# ADR-0008 - Build the bundle from an Xcode project and keep the package

**Feature:** 0000005-app-project-and-icon
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T02:39:30Z

## Context

A shell script wrote the app bundle by hand, with no icon and no entitlements. The handoff notes ask for an `.xcodeproj` or XcodeGen. The quality bar still needs `swift build` and `swift test`.

## Decision

- `SpaciousDisk.xcodeproj` builds the app bundle. It reads five subfolders of `src/spacious`, so a new file in one of them needs no project change.
- `Package.swift` stays for `swift build` and `swift test`.
- The app stays outside the sandbox, because it scans the home folder and the startup disk without an open panel.
- The project turns on the hardened runtime, which notarisation requires.
- `scripts/make-icon.swift` draws the icon.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| XcodeGen | Short text file | Each contributor installs one more tool | Xcode reads a folder on its own now |
| Extend the shell script | No project file | No Xcode archive for signing | The human needs an archive to sign |
| Drop the package | One build file | Loses `swift test` | The quality bar names it |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Gains an `App` folder with the icon and the entitlements |

## Consequences

**Positive:**
- The human can archive the app in Xcode, then sign it after they set a team and a certificate.

**Negative:**
- Two build files describe one app.

**Risks:**
- A setting could differ between them. CI builds both.
- The project repeats the version. `make-app.sh` stops if it differs from `component.yml`.

## Related ADRs

- ADR-0003 - extends
