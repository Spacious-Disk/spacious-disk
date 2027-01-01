# Design - 0000018-scan-memory

## Feature
- Problem: A scan of Macintosh HD peaks at 1.6 GB to 2.2 GB of memory. The system can then fill a nearly full disk with swap files.
- Adoption mode: standard-iterative
- Feature ID: 0000018-scan-memory
- Discovery: see `plan/current/discovery.md`
- Version: 0.15.0 to 0.16.0

## Product Layer
- User stories:
  - US-001: As a Mac user with a nearly full disk, I scan the whole disk without the app taking up gigabytes of memory.
- Acceptance criteria confirmed: 3
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: no slower scan
- Availability target: not applicable to a desktop app
- Scalability target: 5 million items in one scan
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
- In: How `DiskScanner` reads a folder, and how `FileNode` holds a URL
- Out: The limits in Settings, the views, and the rules for what a scan counts
- Deferred: none

## Assumptions
- The path of a folder and the name of a file are enough to find the file. Impact if wrong: the Trash and Quick Look would miss it

## Risks
- A rebuilt path differs from the real one (likelihood low, impact high). A test checks odd names, and the removal tests cover the Trash.
- Other work in the test run disturbs the memory test (likelihood medium, impact low). The limit leaves room on both sides.

## Dependencies
- Upstream: ADR-0012, ADR-0018
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - less-memory | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 01 Jan 2027 @ 11:46 AM UTC
