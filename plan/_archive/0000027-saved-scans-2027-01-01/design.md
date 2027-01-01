# Design - 0000027-saved-scans

## Feature
- Problem: A restart loses the results, and nobody can see what grew since the last scan.
- Adoption mode: standard-iterative
- Feature ID: 0000027-saved-scans
- Discovery: see `plan/current/discovery.md`
- Version: 0.24.0 to 0.25.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I open the app and see my last scan, and a new scan shows me what changed.
- Acceptance criteria confirmed: 6
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: less than one second to show saved results
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the file holds names and sizes, and only the user account can read it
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
- In: A store for scans, the results view, and one setting
- Out: A history of more than one scan, and scans of external disks
- Deferred: none

## Assumptions
- The last scan is the useful point to compare with - impact if wrong: users ask for a longer history

## Risks
- The file shows private names to another user (likelihood low, impact medium). The folder and the file are open to the user account only.
- Old results mislead the user (likelihood medium, impact low). The window shows the date of the scan.
- A large tree makes the save slow (likelihood medium, impact low). The app folds small items and writes the file off the main actor.

## Dependencies
- Upstream: ADR-0019, ADR-0023, ADR-0026
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - saved-scan | ravintio-orchestrator | The light run covers it |
| REQ-002 - saved-setting | ravintio-orchestrator | The light run covers it |
| REQ-003 - changes | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 10:36 PM UTC
