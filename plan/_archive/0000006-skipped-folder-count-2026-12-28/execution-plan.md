# Execution Plan - 0000006-skipped-folder-count

**Feature:** 0000006-skipped-folder-count
**Version:** 0.6.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-count.md](requirements/req-001-count.md) | The scan counts folders that it cannot read |
| [req-002-notice.md](requirements/req-002-notice.md) | The results show the count and how to grant access |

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
| DiskScanner.swift changes | src/spacious/tests/DiskScannerTests.swift | U1 |
| ScanModel.swift changes | src/spacious/tests/ScanModelTests.swift | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/DiskScanner.swift | 0fda791 | U1 |
| src/spacious/Model/ScanModel.swift | f6256f1 | U1 |
| src/spacious/Views/ResultsView.swift | 0fda791 | U2 |
| src/spacious/Views/WelcomeView.swift | 0fda791 | U2 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model/DiskScanner.swift, src/spacious/Model/ScanModel.swift, src/spacious/tests | 1 | The notice needs the count | none |
| U2 | U1 | src/spacious/Views/ResultsView.swift, src/spacious/Views/WelcomeView.swift | 2 | The docs describe the notice | none |
| U3 living docs | U2 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 3 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | macOS reports a denied folder as a read error | the count stays at 0 |

## Open Questions

None.
