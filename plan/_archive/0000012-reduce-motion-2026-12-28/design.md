# Design - 0000012-reduce-motion

## Feature
- Problem: the app slides, grows, and spins items even if the user turned on Reduce Motion. That can make some people feel ill.
- Adoption mode: standard-iterative
- Feature ID: 0000012-reduce-motion
- Discovery: see `plan/current/discovery.md`
- Version: 0.11.0 to 0.12.0

## Product Layer
- User stories:
  - US-001: As a Mac user with Reduce Motion on, I see changes without movement, so that the app is comfortable to use.
- Acceptance criteria confirmed: 4
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the change reads one system setting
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
- In: No movement in the main window and the settings while Reduce Motion is on
- Out: A setting in the app itself, and the motion of system panels
- Deferred: none

## Assumptions
- SwiftUI reports a change of the setting while the app runs - impact if wrong: the user has to open the app again

## Risks
- A new animation escapes the rule (likelihood low, impact medium). The rule sits at the top of each window and covers every view below it.

## Dependencies
- Upstream: 0000011-menu-commands
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - no-animation | ravintio-orchestrator | The light run covers it |
| REQ-002 - still-views | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 04:11 AM UTC
