# Execution Plan - 0000035-scan-history

**Feature:** 0000035-scan-history
**Version:** 0.33.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-keep.md](requirements/req-001-keep.md) | The app keeps several scans of a location |
| [req-002-compare.md](requirements/req-002-compare.md) | A view lists the biggest changes since a scan |

## Non-Functional Requirements

| ID | Category | Requirement | Target | Measurement |
|----|----------|------------|--------|-------------|
| NFR-001 | Quality | The build is clean | 0 errors and 0 warnings | Build output |

## API Summary

None.

## Data Model Summary

A new folder `History` inside the folder of the saved scans. No stored field changes.

## Test impact

| Cause | Test | Unit |
|-------|------|------|
| History and comparison | src/spacious/tests/HistoryTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/SavedScan.swift | 847576a | U1 |
| src/spacious/Model/ScanModel.swift | 80406b3 | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model/ScanHistory.swift, src/spacious/Views/ChangesView.swift, src/spacious/tests/HistoryTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Ten scans are enough | the limit is one number |

## Open Questions

None.
