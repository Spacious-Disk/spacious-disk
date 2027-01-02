# Design - 0000029-treemap

## Feature
- Problem: The ring and the list show one level. The user must open each folder to see where the space sits below it.
- Adoption mode: standard-iterative
- Feature ID: 0000029-treemap
- Discovery: see `plan/current/discovery.md`
- Version: 0.26.0 to 0.27.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see several levels of a folder at once, so that I can spot a large item deep inside it.
- Acceptance criteria confirmed: 4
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
- In: A layout type, a treemap view, a switch, and a menu command
- Out: A 3D treemap
- Deferred: none

## Assumptions
- Four levels are enough at one time - impact if wrong: the user opens a folder to see more

## Risks
- A large folder takes long to draw (likelihood low, impact medium). The layout stops at four levels and skips tiny areas.

## Dependencies
- Upstream: ADR-0010
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - layout | ravintio-orchestrator | The light run covers it |
| REQ-002 - switch | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 07:08 AM UTC
