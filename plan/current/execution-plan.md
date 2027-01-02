# Execution Plan - 0000030-statistics

**Feature:** 0000030-statistics
**Version:** 0.28.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-tally.md](requirements/req-001-tally.md) | The scan counts every file by extension and age |
| [req-002-view.md](requirements/req-002-view.md) | A view shows the tally |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Quality | The build is clean | 0 errors and 0 warnings | Build output |

## API Summary

None.

## Data Model Summary

One optional field, `statistics`, in a saved scan.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| Tally, groups, and the saved field | src/spacious/tests/StatisticsTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/DiskScanner.swift | 16024a0 | U1 |
| src/spacious/Model/SavedScan.swift | 16024a0 | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model, src/spacious/Views/StatisticsView.swift, src/spacious/tests/StatisticsTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The tally describes the time of the scan | a note tells the user the date |

## Open Questions

None.
