# Design - 0000033-details-tree

## Feature
- Problem: The user can not compare items in different folders side by side, or sort them by date or count.
- Adoption mode: standard-iterative
- Feature ID: 0000033-details-tree
- Discovery: see `plan/current/discovery.md`
- Version: 0.30.0 to 0.31.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I expand folders in one table and sort it, so that I can compare items at different levels.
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
- In: A third style of the Folders view and a menu command
- Out: Columns that the user can add or remove
- Deferred: none

## Assumptions
- The user starts with closed folders - impact if wrong: one click opens each

## Risks
- A sort of a large folder is slow (likelihood low, impact low). A folder holds at most 1,001 entries.

## Dependencies
- Upstream: ADR-0030
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - tree | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 07:41 AM UTC
