# Design - 0000030-statistics

## Feature
- Problem: The user can not see whether videos, archives, or old files take up the space.
- Adoption mode: standard-iterative
- Feature ID: 0000030-statistics
- Discovery: see `plan/current/discovery.md`
- Version: 0.27.0 to 0.28.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see the space of each kind, extension, and age group, so that I know what to look for.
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
- In: A tally in the scanner, a field in the saved scan, and a view
- Out: Statistics for each owner
- Deferred: none

## Assumptions
- The tally describes the time of the scan - impact if wrong: a note tells the user the date

## Risks
- The tally slows the scan down (likelihood medium, impact medium). The agent measures the scan before and after.

## Dependencies
- Upstream: ADR-0027 and ADR-0028
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - tally | ravintio-orchestrator | The light run covers it |
| REQ-002 - view | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 07:16 AM UTC
