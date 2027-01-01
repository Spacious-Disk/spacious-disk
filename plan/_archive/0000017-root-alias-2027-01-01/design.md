# Design - 0000017-root-alias

## Feature
- Problem: a scan of Macintosh HD counts almost every file twice, because macOS lists the whole disk again as `/.nofollow`.
- Adoption mode: standard-iterative
- Feature ID: 0000017-root-alias
- Discovery: see `plan/current/discovery.md`
- Version: 0.14.0 to 0.15.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see each file on the startup disk once, so that the total matches the space in use.
- Acceptance criteria confirmed: 3
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the change reads the file numbers of the folders at the top of a scan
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
- In: The second name of the startup disk in a scan of `/`
- Out: The memory use of a large scan, and files that share space as copies
- Deferred: none

## Assumptions
- The second name keeps the same device number and file number as the top folder - impact if wrong: the scan counts the disk twice again

## Risks
- A later macOS adds another route to the same files (likelihood low, impact high). The check compares file numbers, so it covers any second name of the top folder.

## Dependencies
- Upstream: 0000016-disk-total
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - count-once | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 10:19 AM UTC
