# Execution Plan - 0000001-build-and-run

**Feature:** 0000001-build-and-run
**Version:** 0.1.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-build-and-launch.md](requirements/req-001-build-and-launch.md) | The app builds, launches, and scans |
| [req-002-rename.md](requirements/req-002-rename.md) | The app and docs use the new name |
| [req-003-licence-and-checks.md](requirements/req-003-licence-and-checks.md) | The licence exists and the prose check passes |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Compatibility | The app supports macOS 15 | `minos` reads 15.0 | `vtool -show-build` on the binary |
| NFR-002 | Quality | The build is clean | 0 errors | `swift build` output |

## API Summary

None.

## Data Model Summary

None. The app keeps scan results in memory.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Changed source and script files | none found | U1, U2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| Package.swift | 0fda791 | U1 |
| src/spacious/Settings/SettingsView.swift | 0fda791 | U1 |
| src/spacious/SpaciousApp.swift | 0fda791 | U2 |
| scripts/make-app.sh | 0fda791 | U2 |
| README.md | 0fda791 | U3 |
| HANDOFF.md | 0fda791 | U3 |
| LICENSE | new | U3 |
| docs/about.md | new | U4 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | Package.swift, src/spacious/Settings/SettingsView.swift | 1 | Every later check needs a build | .build |
| U2 | U1 | src/spacious/SpaciousApp.swift, scripts/make-app.sh | 2 | The bundle check uses the build folder | .build |
| U3 | U2 | LICENSE, README.md, HANDOFF.md, plan/state/prose-baseline.json | 3 | The docs describe the finished bundle | none |
| U4 living docs | U3 | docs/about.md, docs/decisions-index.md, docs/changelog.md | 4 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | A contributor has Xcode 26 or later | The build fails on the macOS 26 APIs |

## Open Questions

None.
