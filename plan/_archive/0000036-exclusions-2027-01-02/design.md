# Design - 0000036-exclusions

## Feature
- Problem: The user can not keep a folder out of the results, such as a backup or build output.
- Adoption mode: standard-iterative
- Feature ID: 0000036-exclusions
- Discovery: see `plan/current/discovery.md`
- Version: 0.33.0 to 0.34.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I list folders and names to leave out, so that a scan is faster and shows what matters to me.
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
- In: Rules, a settings tab, a menu command, and a notice
- Out: Rules by size or date
- Deferred: none

## Assumptions
- The user starts without a rule - impact if wrong: a new preference is empty

## Risks
- A forgotten rule hides a large folder (likelihood medium, impact medium). Each result shows a notice with the number of items that the scan left out.

## Dependencies
- Upstream: ADR-0022
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - rules | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 08:09 AM UTC
