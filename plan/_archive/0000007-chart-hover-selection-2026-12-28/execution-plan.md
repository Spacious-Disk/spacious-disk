# Execution Plan - 0000007-chart-hover-selection

**Feature:** 0000007-chart-hover-selection
**Version:** 0.7.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-hit-test.md](requirements/req-001-hit-test.md) | The app finds the segment under a point |
| [req-002-link.md](requirements/req-002-link.md) | The chart and the list highlight the same item |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Quality | The build is clean | 0 errors and 0 warnings | Build output |

## API Summary

None.

## Data Model Summary

No stored data changes.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| UsageChart.swift changes | src/spacious/tests/ChartSlicesTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Views/UsageChart.swift | 0fda791 | U1, U2 |
| src/spacious/Views/ResultsView.swift | b95d747 | U2 |
| src/spacious/Views/ItemRow.swift | 0fda791 | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Views/ChartSlices.swift, src/spacious/tests/ChartSlicesTests.swift | 1 | The views use the hit test | none |
| U2 | U1 | src/spacious/Views/UsageChart.swift, src/spacious/Views/ResultsView.swift, src/spacious/Views/ItemRow.swift | 2 | The docs describe the hover | none |
| U3 living docs | U2 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 3 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Swift Charts keeps drawing sectors clockwise from the top | the highlight lands on the wrong segment |

## Open Questions

None.
