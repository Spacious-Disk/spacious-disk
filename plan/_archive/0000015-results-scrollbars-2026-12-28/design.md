# Design - 0000015-results-scrollbars

## Feature
- Problem: after a scan that skips folders, the content is taller than the window. The scrollbars, the chart, and the sidebar items then sit outside it.
- Adoption mode: standard-iterative
- Feature ID: 0000015-results-scrollbars
- Discovery: see `plan/current/discovery.md`
- Version: 0.12.0 to 0.13.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I see the whole results window after any scan, so that I can scroll the list and use the sidebar.
- Acceptance criteria confirmed: 5
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the change reads and writes no data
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
- In: The size of the results views in the main window
- Out: The minimum window size, and the design of the notice
- Deferred: none

## Assumptions
- No other view reports a minimum height above the window height - impact if wrong: the new frame hides the lower edge of that view

## Risks
- A short window cuts off the chart (likelihood medium, impact low). The chart card scrolls if it does not fit.

## Dependencies
- Upstream: 0000012-reduce-motion
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - content-fits | ravintio-orchestrator | The light run covers it |
| REQ-002 - chart-fits | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 05:27 AM UTC
