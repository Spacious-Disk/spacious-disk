# Design - 0000001-build-and-run

## Feature
- Problem: a Mac user cannot run the disk analyser, because the source does not compile and the app has no licence or final name.
- Adoption mode: retrofit
- Feature ID: 0000001-build-and-run
- Discovery: see `plan/current/discovery.md`
- Version: 0.1.0, the first release

## Product Layer
- User stories:
  - US-001: As a Mac user, I build and launch the app, so that I can see what fills a folder.
  - US-002: As a Mac user, I see the name Spacious Disk, so that I can tell the app from other products.
  - US-003: As a contributor, I find a licence and passing checks, so that I can use and change the code.
- Acceptance criteria confirmed: 8
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: not applicable to a desktop app
- Scalability target: deferred - recorded in scope
- Security: no sign-in and no network. The app runs with the user's own file access. File names and sizes stay on the Mac.
- Data privacy: no regulated data. Scan results stay in memory.
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Swift 6 tools in Swift 5 mode, SwiftUI, Swift Charts, no database, GitHub Actions. Build target: local
- Components: `spacious`, the macOS app
- Data ownership: `spacious` owns its `UserDefaults` preferences
- Deployment: an ad-hoc signed bundle at `build/Spacious Disk.app`
- API versioning: not applicable

## Component Paths
- src/spacious/
- scripts/
- docs/
- Package.swift
- ./LICENSE
- README.md
- HANDOFF.md
- product.yml

## Scope
- In: the package path, the compile fix, the rename, the MIT licence, the corrected docs, and the prose baseline
- Out: new app features and any change to the architecture
- Deferred:
  - The component manifest, to 0000002. It blocks a derived product version.
  - Unit tests and a Swift CI job, to 0000003. CI cannot catch a Swift build failure until then.
  - Scan speed and memory targets, to 0000004. They block no work here.

## Assumptions
- A contributor has Xcode 26 or later - impact if wrong: the build fails on the macOS 26 APIs

## Risks
- The app builds but shows a layout fault (likelihood medium, impact medium). The human's visual check stays open in the report.
- The bundle ID changes after a release (likelihood low, impact medium). Users would lose their preferences.

## Dependencies
- Upstream: none
- Downstream: every later roadmap row
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - build-and-launch | ravintio-orchestrator | The light run covers a two-line fix |
| REQ-002 - rename | ravintio-orchestrator | The light run covers a text change |
| REQ-003 - licence-and-checks | ravintio-orchestrator | The light run covers one new file and a baseline |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 27 Dec 2026 @ 05:41 PM UTC
