# Design - 0000003-scanner-unit-tests

## Feature
- Problem: a contributor can't tell whether a change breaks the scan, because no unit test exists. The app also shows wrong counts after a removal.
- Adoption mode: standard-iterative
- Feature ID: 0000003-scanner-unit-tests
- Discovery: see `plan/current/discovery.md`
- Version: 0.2.0 to 0.3.0

## Product Layer
- User stories:
  - US-001: As a contributor, I run `swift test`, so that I know the scan still works.
  - US-002: As a Mac user, I see correct sizes and counts after a removal, so that I can trust the results.
  - US-003: As a contributor, I see a macOS build in CI, so that a broken build can't merge.
- Acceptance criteria confirmed: 7
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: the whole unit suite runs in under 10 s
- Availability target: not applicable to a desktop app
- Scalability target: deferred - recorded in scope
- Security: no sign-in and no network. Tests touch temporary folders only.
- Data privacy: no user data
- Observability: standard defaults
- Cost boundary: GitHub runs macOS jobs free for a public repository

## Engineering Layer
- Stack: Swift 6 tools in Swift 5 mode, SwiftUI, Swift Charts, Swift Testing, no database, GitHub Actions. Build target: local
- Components: `spacious`, the macOS app
- Data ownership: `spacious` owns its `UserDefaults` preferences
- Deployment: an ad-hoc signed bundle at `build/Spacious Disk.app`
- API versioning: not applicable

## Component Paths
- src/spacious/
- scripts/
- docs/
- .github/workflows/
- Package.swift
- product.yml
- README.md
- HANDOFF.md

## Scope
- In: tests for `DiskScanner` and `applyRemoval`, the `applyRemoval` fix, and a macOS CI job
- Out: view tests and any test that moves a file to the Trash
- Deferred:
  - Scan speed and memory targets, to 0000004
  - The number in the name of an aggregate entry, which stays fixed after a removal

## Assumptions
- A GitHub macOS runner has Xcode 26 or later - impact if wrong: the CI job can't build the app

## Risks
- A test could touch the human's files (likelihood low, impact high). Each test builds its own temporary folder and never calls `trashItem`.
- The runner's older Swift version could reject the code (likelihood medium, impact medium). The PR run shows it before the merge.

## Dependencies
- Upstream: 0000002-component-docs
- Downstream: every later roadmap row
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - scanner-tests | ravintio-orchestrator | The light run covers one test file |
| REQ-002 - removal | ravintio-orchestrator | The light run covers a small fix with tests |
| REQ-003 - swift-ci | ravintio-orchestrator | The light run covers one workflow |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 01:32 AM UTC
