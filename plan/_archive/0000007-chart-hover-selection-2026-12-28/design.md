# Design - 0000007-chart-hover-selection

## Feature
- Problem: the user can't tell which row a segment stands for without a click, and the click doesn't select the row.
- Adoption mode: standard-iterative
- Feature ID: 0000007-chart-hover-selection
- Discovery: see `plan/current/discovery.md`
- Version: 0.6.0 to 0.7.0

## Product Layer
- User stories:
  - US-001: As a Mac user, I point at a chart segment and see its row, so that I can link the chart to the list.
- Acceptance criteria confirmed: 5
- Constraints: the limits in `plan/north-star.md`
- Integrations: none

## Architecture Layer
- Latency target: the highlight follows the pointer
- Availability target: not applicable to a desktop app
- Scalability target: 100,000 files in one scan
- Security: the change reads the pointer position inside the app window only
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
- In: Hover on the chart, the legend, and the rows, and a click that selects the row
- Out: A list that scrolls to the row, and hover in the Largest Files view
- Deferred: none

## Assumptions
- Swift Charts keeps drawing sectors clockwise from the top - impact if wrong: the highlight lands on the wrong segment

## Risks
- The angle maths and the drawn chart disagree (likelihood medium, impact medium). The agent compares both on a rendered chart.

## Dependencies
- Upstream: 0000006-skipped-folder-count
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - hit-test | ravintio-orchestrator | The light run covers it |
| REQ-002 - link | ravintio-orchestrator | The light run covers it |

## Repo Instructions
None

## Confirmation

Agent confirmed against plan/north-star.md: yes // Date and Time confirmed: 28 Dec 2026 @ 02:56 AM UTC
