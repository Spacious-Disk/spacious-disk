# Design - 0000034-exports

## Feature
- Problem: The user can not keep, share, or process the results outside the app.
- Adoption mode: standard-iterative
- Feature ID: 0000034-exports
- Discovery: see `plan/current/discovery.md`
- Version: 0.31.0 to 0.32.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I save a report of a folder, so that I can share it or open it in a spreadsheet.
- Acceptance criteria confirmed: 4
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the app writes one file, where the user says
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
- In: A report type, three formats, and a sheet
- Out: Excel files. Excel opens CSV
- Deferred: none

## Assumptions
- CSV is enough for a spreadsheet - impact if wrong: the user converts it

## Risks
- A spreadsheet runs a file name as a formula (likelihood low, impact medium). The CSV holds full paths, which start with a slash.

## Dependencies
- Upstream: ADR-0031
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - formats | ravintio-orchestrator | The light run covers it |
| REQ-002 - scope | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 02 Jan 2027 @ 07:49 AM UTC
