# Design - 0000037-command-line

## Feature
- Problem: The user can not scan on a schedule or from a script.
- Adoption mode: standard-iterative
- Feature ID: 0000037-command-line
- Discovery: see `plan/current/discovery.md`
- Version: 0.34.0 to 0.35.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I run a scan from Terminal or a schedule, so that I get a report without opening the app.
- Acceptance criteria confirmed: 3
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the command reads and writes with the rights of the user who runs it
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
- In: A command in the app and a guide to schedule it
- Out: A schedule inside the app and a command that removes files
- Deferred: none

## Assumptions
- The user can edit a launchd file - impact if wrong: the guide gives a complete one

## Risks
- A normal start of the app opens no window (likelihood low, impact high). Only the first argument `scan`, `--help`, or `--version` starts the command.

## Dependencies
- Upstream: ADR-0035
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - scan | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 08:26 AM UTC
