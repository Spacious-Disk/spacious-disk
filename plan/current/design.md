# Design - 0000025-external-disks

## Feature
- Problem: A user with an external disk has to find it through the folder picker each time.
- Adoption mode: standard-iterative
- Feature ID: 0000025-external-disks
- Discovery: see `plan/current/discovery.md`
- Version: 0.22.0 to 0.23.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I pick an external disk in the sidebar, so that I can scan it with one click.
- Acceptance criteria confirmed: 3
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: macOS asks the user before the app reads a removable disk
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
- In: The sidebar, the gauge, and the store of scans
- Out: Network disks, and the Trash of an external disk
- Deferred: none

## Assumptions
- Users scan network disks rarely - impact if wrong: they use the folder picker

## Risks
- A new disk has the name of an old one (likelihood low, impact medium). The app drops the results of a disk when it goes away.

## Dependencies
- Upstream: ADR-0017, ADR-0021
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - disk-list | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 10:13 PM UTC
