# Design - 0000020-disk-first

## Feature
- Problem: Most people want to see the whole disk first, but the app opens on Home.
- Adoption mode: standard-iterative
- Feature ID: 0000020-disk-first
- Discovery: see `plan/current/discovery.md`
- Version: 0.17.0 to 0.18.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I open the app and scan my whole disk with one click, so that I see all my used space.
- Acceptance criteria confirmed: 2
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
- In: The first selection, the order of the sidebar, and the name of the startup disk
- Out: A scan that starts by itself
- Deferred: none

## Assumptions
- Most people want to start with the whole disk - impact if wrong: they click Home first

## Risks
- A disk scan takes longer than a scan of Home (likelihood high, impact low). The user can stop it, and later features show progress and reuse the results.

## Dependencies
- Upstream: ADR-0017
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - disk-first | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 09:36 PM UTC
