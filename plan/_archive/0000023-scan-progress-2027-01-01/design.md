# Design - 0000023-scan-progress

## Feature
- Problem: A disk scan takes minutes, and nobody can tell how far it is.
- Adoption mode: standard-iterative
- Feature ID: 0000023-scan-progress
- Discovery: see `plan/current/discovery.md`
- Version: 0.20.0 to 0.21.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see how far a scan is, so that I know whether to wait.
- Acceptance criteria confirmed: 3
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
- In: `ScanModel` and the scan screen
- Out: An estimate of the time left
- Deferred: none

## Assumptions
- The found space grows at a steady pace - impact if wrong: the percentage moves in jumps

## Risks
- Folders that the scan skips hold much of the space (likelihood medium, impact low). The screen says "about", and the scan ends from a lower number.

## Dependencies
- Upstream: ADR-0017, ADR-0020
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - progress | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 09:52 PM UTC
