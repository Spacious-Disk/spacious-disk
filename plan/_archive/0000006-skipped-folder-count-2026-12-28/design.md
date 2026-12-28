# Design - 0000006-skipped-folder-count

## Feature
- Problem: the scan counts a folder that it can't read as empty and says nothing. A total can look right and be too low.
- Adoption mode: standard-iterative
- Feature ID: 0000006-skipped-folder-count
- Discovery: see `plan/current/discovery.md`
- Version: 0.5.0 to 0.6.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see how many folders the scan could not read, so that I know if the totals are too low.
- Acceptance criteria confirmed: 5
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the app only opens a settings page. The user grants the access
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
- In: A count of unreadable folders, and a notice in the results with a link to the settings
- Out: A list of the folders, and a retry for one folder
- Deferred: none

## Assumptions
- macOS reports a denied folder as a read error - impact if wrong: the count stays at 0

## Risks
- The notice promises more than Full Disk Access gives (likelihood medium, impact low). The text says that some folders stay closed.

## Dependencies
- Upstream: 0000005-app-project-and-icon
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - count | ravintio-orchestrator | The light run covers it |
| REQ-002 - notice | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 02:47 AM UTC
