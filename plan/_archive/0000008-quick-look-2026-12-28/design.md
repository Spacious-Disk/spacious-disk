# Design - 0000008-quick-look

## Feature
- Problem: the user has to open Finder to see what a file is before they remove it.
- Adoption mode: standard-iterative
- Feature ID: 0000008-quick-look
- Discovery: see `plan/current/discovery.md`
- Version: 0.7.0 to 0.8.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I press the spacebar to preview a selected file, so that I know what it is before I remove it.
- Acceptance criteria confirmed: 4
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: the panel opens at once
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the app hands file addresses to the system panel. It opens no file itself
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
- In: The spacebar and a menu item for Quick Look, in both result views
- Out: Thumbnails in the list, and a toolbar button
- Deferred: none

## Assumptions
- The list or the table has the focus after a click - impact if wrong: the spacebar does nothing

## Risks
- A preview downloads a file that iCloud keeps online (likelihood low, impact low). The user asks for each preview.

## Dependencies
- Upstream: 0000007-chart-hover-selection
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - preview | ravintio-orchestrator | The light run covers it |
| REQ-002 - menu | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 03:03 AM UTC
