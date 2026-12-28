# Design - 0000004-verification-checklist

## Feature
- Problem: nobody has worked through the checklist, so a Mac user can't tell which parts of the app work.
- Adoption mode: standard-iterative
- Feature ID: 0000004-verification-checklist
- Discovery: see `plan/current/discovery.md`
- Version: 0.3.0 to 0.4.0

## Product Layer
- User stories:
  - US-001: As a contributor, I run tests for the scan lifecycle, navigation, and removals, so that a change can't break them unseen.
  - US-002: As a Mac user, I scan a large folder quickly, so that the app stays usable.
  - US-003: As the owner, I read which checks pass and which need me, so that I know what to look at.
- Acceptance criteria confirmed: 6
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: a scan of 100,000 files takes under 10 s
- Availability target: not applicable to a desktop app
- Scalability target: that scan uses under 500 MB of memory
- Security: no sign-in and no network. Tests touch temporary folders only.
- Data privacy: no user data
- Observability: standard defaults
- Cost boundary: not constrained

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
- Package.swift
- product.yml
- README.md
- HANDOFF.md

## Scope
- In: `ScanModel` tests, a move function that a test can replace, a large-scan measurement, and evidence for each check
- Out: a scan of the human's files, and any claim that a visual check passed
- Deferred:
  - The `⌘⌫` key, to 0000011

## Assumptions
- A temporary folder of 100,000 files behaves like a real one - impact if wrong: the speed figure misleads

## Risks
- A test moves a file to the human's Trash (likelihood low, impact medium). Each test passes its own move function.
- A timing test fails on a slow CI runner (likelihood medium, impact low). The measurement stays out of the suite.

## Dependencies
- Upstream: 0000003-scanner-unit-tests
- Downstream: 0000011-menu-commands takes the key check
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - scan-model | ravintio-orchestrator | The light run covers one test file and one small seam |
| REQ-002 - large-scan | ravintio-orchestrator | The light run covers one measurement |
| REQ-003 - checklist | ravintio-orchestrator | The light run covers one doc section |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 02:20 AM UTC
