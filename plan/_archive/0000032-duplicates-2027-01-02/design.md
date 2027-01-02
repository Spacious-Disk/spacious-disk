# Design - 0000032-duplicates

## Feature
- Problem: The user can not see which files exist twice, and a wrong guess loses data.
- Adoption mode: standard-iterative
- Feature ID: 0000032-duplicates
- Discovery: see `plan/current/discovery.md`
- Version: 0.29.0 to 0.30.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I find files with the same content, so that I can remove the extra copies and keep one.
- Acceptance criteria confirmed: 5
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the app reads the content of files and keeps only a digest in memory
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
- In: A finder, a view, and a check before each move. A faster search by path, too
- Out: Duplicate folders, and a swap of copies for links
- Deferred: none

## Assumptions
- Two files with the same SHA-256 digest have the same content - impact if wrong: none in practice

## Risks
- The user removes a file that an app needs (likelihood low, impact high). The app leaves out the Library, bundles, and system folders by default, and a move goes to the Trash.
- The search reads many gigabytes (likelihood medium, impact medium). Most files drop out after the size and the sample, and the user can stop the search.

## Dependencies
- Upstream: ADR-0019 and ADR-0032
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - find | ravintio-orchestrator | The light run covers it |
| REQ-002 - remove | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 07:34 AM UTC
