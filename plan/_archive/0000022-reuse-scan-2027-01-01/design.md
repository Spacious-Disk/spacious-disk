# Design - 0000022-reuse-scan

## Feature
- Problem: After a long disk scan, Home and the other locations still ask for a scan of their own.
- Adoption mode: standard-iterative
- Feature ID: 0000022-reuse-scan
- Discovery: see `plan/current/discovery.md`
- Version: 0.19.0 to 0.20.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I scan my disk once and then look at Home or Downloads without another wait.
- Acceptance criteria confirmed: 5
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: no new access to files
- Data privacy: names and sizes stay on this Mac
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
- docs/
- SpaciousDisk.xcodeproj/
- product.yml
- README.md
- HANDOFF.md

## Scope
- In: `SessionStore`, `ScanModel`, and the breadcrumbs
- Out: Results that two windows share
- Deferred: none

## Assumptions
- The user accepts results as old as the disk scan - impact if wrong: they press Rescan

## Risks
- A removal counts twice in a shared tree (likelihood medium, impact medium). The app changes a shared tree once, and the other locations only refresh their lists.
- A folder that the scan skipped looks empty (likelihood medium, impact medium). The location asks for its own scan in that case.

## Dependencies
- Upstream: ADR-0021, ADR-0022
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - reuse | ravintio-orchestrator | The light run covers it |
| REQ-002 - shared-removal | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 09:47 PM UTC
