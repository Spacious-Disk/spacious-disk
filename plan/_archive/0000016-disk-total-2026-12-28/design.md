# Design - 0000016-disk-total

## Feature
- Problem: a disk scan leaves out everything that it can't read, so its total is lower than the space in use.
- Adoption mode: standard-iterative
- Feature ID: 0000016-disk-total
- Discovery: see `plan/current/discovery.md`
- Version: 0.13.0 to 0.14.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see all the used space on a disk, so that I know how much the scan can't explain.
- Acceptance criteria confirmed: 6
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the change reads the size and the free space of a disk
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
- In: Used, Available, and the Unknown item for a scan of a whole disk
- Out: The true size of a single folder with skipped content, and the parts of the Unknown item
- Deferred: none

## Assumptions
- macOS reports the free space of the disk correctly - impact if wrong: the Unknown item is too large or too small

## Risks
- Copies that share space make the found files larger than Used (likelihood medium, impact low). The app then shows no Unknown item.

## Dependencies
- Upstream: 0000015-results-scrollbars
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - used-total | ravintio-orchestrator | The light run covers it |
| REQ-002 - unknown-item | ravintio-orchestrator | The light run covers it |
| REQ-003 - used-and-available | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 05:41 AM UTC
