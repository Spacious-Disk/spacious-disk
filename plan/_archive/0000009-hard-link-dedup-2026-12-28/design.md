# Design - 0000009-hard-link-dedup

## Feature
- Problem: the scan adds the size of a hard-linked file for each of its names. A total can be higher than the space on the disk.
- Adoption mode: standard-iterative
- Feature ID: 0000009-hard-link-dedup
- Discovery: see `plan/current/discovery.md`
- Version: 0.8.0 to 0.9.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see each file counted once, so that the totals match the disk.
- Acceptance criteria confirmed: 6
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: at most 10% slower on 100,000 files
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the app reads the file number and the device number, and stores neither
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
- In: One count for each hard-linked file in a scan
- Out: APFS clones, which share blocks under different file numbers
- Deferred: none

## Assumptions
- macOS reports the right link count - impact if wrong: the scan counts a file twice, as before

## Risks
- Parallel branches count the same file twice (likelihood medium, impact medium). One lock guards the register, and a test uses links in many branches.
- The scan gets slower (likelihood low, impact medium). The agent times 100,000 files before and after.

## Dependencies
- Upstream: 0000008-quick-look
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - dedup | ravintio-orchestrator | The light run covers it |
| REQ-002 - accuracy | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 03:11 AM UTC
