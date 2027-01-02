# Design - 0000038-space-alert

## Feature
- Problem: The user learns that a disk is full only when macOS says so.
- Adoption mode: standard-iterative
- Feature ID: 0000038-space-alert
- Discovery: see `plan/current/discovery.md`
- Version: 0.35.0 to 0.36.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see a notice when a disk has little space left, so that I can act in time.
- Acceptance criteria confirmed: 3
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the app asks for permission to send notifications only when the user turns them on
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
- In: A check, a notice, a notification, and two settings
- Out: A helper that runs without the app
- Deferred: none

## Assumptions
- A check every 5 minutes is enough - impact if wrong: the time is one number

## Risks
- The notice annoys the user (likelihood medium, impact low). The user can hide it until the disk recovers, or turn it off.

## Dependencies
- Upstream: ADR-0026
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - alert | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 08:36 AM UTC
