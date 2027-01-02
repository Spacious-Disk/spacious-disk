# Design - 0000039-review-fixes

## Feature
- Problem: Some new parts act on the wrong item, show old results, or miss a case.
- Adoption mode: standard-iterative
- Feature ID: 0000039-review-fixes
- Discovery: see `plan/current/discovery.md`
- Version: 0.36.0 to 0.37.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I trust that a command acts on what I see, so that I can free space without worry.
- Acceptance criteria confirmed: 6
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the change narrows what a command can reach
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
- In: The 20 faults from the two reviews
- Out: New features
- Deferred: none

## Assumptions
- The reviews found the main faults - impact if wrong: the human reports the rest

## Risks
- A fix breaks another part (likelihood low, impact medium). Every older test still runs.

## Dependencies
- Upstream: ADR-0033, ADR-0036
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - trash | ravintio-orchestrator | The light run covers it |
| REQ-002 - results | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 08:51 AM UTC
