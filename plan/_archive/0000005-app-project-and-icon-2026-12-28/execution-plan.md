# Execution Plan - 0000005-app-project-and-icon

**Feature:** 0000005-app-project-and-icon
**Version:** 0.5.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-icon.md](requirements/req-001-icon.md) | The app has an icon |
| [req-002-project.md](requirements/req-002-project.md) | An Xcode project builds the app bundle |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Quality | Both builds are clean | 0 errors and 0 warnings | Build output |

## API Summary

None.

## Data Model Summary

No stored data changes. The bundle ID stays, so preferences stay.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Package.swift changes | src/spacious/tests | U2 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| Package.swift | 0b478e5 | U2 |
| scripts/make-app.sh | 8b66177 | U2 |
| .github/workflows/swift.yml | 0b478e5 | U2 |
| README.md | 0b478e5 | U3 |
| HANDOFF.md | f6256f1 | U3 |
| src/spacious/component.yml | f6256f1 | U3 |
| scripts/make-icon.swift | new | U1 |
| src/spacious/App/ | new | U1, U2 |
| SpaciousDisk.xcodeproj/project.pbxproj | new | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | scripts/make-icon.swift, src/spacious/App/Assets.xcassets | 1 | The project needs the icon | none |
| U2 | U1 | SpaciousDisk.xcodeproj, src/spacious/App/Spacious.entitlements, Package.swift, scripts/make-app.sh, .github/workflows/swift.yml | 2 | The docs describe the build | build |
| U3 living docs | U2 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml | 3 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Each contributor has Xcode 26 or later | The project doesn't open |

## Open Questions

None.
