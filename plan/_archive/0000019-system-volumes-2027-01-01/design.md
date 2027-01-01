# Design - 0000019-system-volumes

## Feature
- Problem: Unknown mixes the hidden macOS volumes with protected folders. A user with Full Disk Access expects it to go away.
- Adoption mode: standard-iterative
- Feature ID: 0000019-system-volumes
- Discovery: see `plan/current/discovery.md`
- Version: 0.16.0 to 0.17.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see how much space the macOS volumes use, so that I know what Full Disk Access can change.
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
- In: The items of a disk scan, the chart, the notice, and the help text
- Out: Files inside the macOS volumes, and volumes that the user added
- Deferred: none

## Assumptions
- macOS mounts its volumes under `/System/Volumes`, and Recovery at `/Volumes/Recovery` - impact if wrong: their space stays in the unidentified item

## Risks
- A volume counts twice (likelihood low, impact medium). The app leaves out the startup volume and its data volume, and counts each other volume once.

## Dependencies
- Upstream: ADR-0017, ADR-0018
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - volumes-item | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 02:15 PM UTC
