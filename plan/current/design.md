# Design - 0000031-scan-search

## Feature
- Problem: The user can not find a file or folder by name unless it is one of the largest files.
- Adoption mode: standard-iterative
- Feature ID: 0000031-scan-search
- Discovery: see `plan/current/discovery.md`
- Version: 0.28.0 to 0.29.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I search the scan by name, size, kind, and age, so that I find what I want to remove.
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
- In: A search type, a view, and menu commands
- Out: Search inside file contents
- Deferred: none

## Assumptions
- Small files that the scan folded away matter less - impact if wrong: a note names their number

## Risks
- A search over a whole disk is slow (likelihood medium, impact medium). The search runs off the main thread and waits for a pause in the typing.
- The user removes an item twice (likelihood low, impact low). The app drops items inside a selected folder.

## Dependencies
- Upstream: ADR-0027
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - search | ravintio-orchestrator | The light run covers it |
| REQ-002 - act | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 07:26 AM UTC
