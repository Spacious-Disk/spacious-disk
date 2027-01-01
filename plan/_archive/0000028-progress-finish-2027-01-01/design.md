# Design - 0000028-progress-finish

## Feature
- Problem: At the end of a disk scan, the ring jumps from a share back to a spinning arc.
- Adoption mode: standard-iterative
- Feature ID: 0000028-progress-finish
- Discovery: see `plan/current/discovery.md`
- Version: 0.25.0 to 0.26.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see the ring fill up when the scan ends, so that I know the scan has ended.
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
- In: `ScanModel.progress`
- Out: The look of the ring
- Deferred: none

## Assumptions
- The screen fades out after the phase changes - impact if wrong: the full ring never shows

## Risks
- The ring looks full after a stop (likelihood low, impact low). A stop clears the expected size.

## Dependencies
- Upstream: ADR-0024
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - full-ring | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 10:58 PM UTC
