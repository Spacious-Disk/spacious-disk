# Design - 0000024-trash-size

## Feature
- Problem: The user moves items to the Trash and sees no free space, because nothing reminds them to empty it.
- Adoption mode: standard-iterative
- Feature ID: 0000024-trash-size
- Discovery: see `plan/current/discovery.md`
- Version: 0.21.0 to 0.22.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see how much the Trash holds, so that I remember to empty it.
- Acceptance criteria confirmed: 4
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the app reads the Trash folder when the user comes back to the app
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
- In: `ScanModel`, `FileNode`, and one notice
- Out: A button that empties the Trash, and the Trash of other disks
- Deferred: none

## Assumptions
- The user empties the Trash in Finder - impact if wrong: the notice stays

## Risks
- A large Trash takes long to measure (likelihood low, impact low). The app measures it off the main actor.

## Dependencies
- Upstream: ADR-0006, ADR-0023
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - trash-notice | ravintio-orchestrator | The light run covers it |
| REQ-002 - trash-refresh | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 10:02 PM UTC
