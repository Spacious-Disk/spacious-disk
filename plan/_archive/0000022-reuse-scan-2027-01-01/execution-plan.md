# Execution Plan - 0000022-reuse-scan

**Feature:** 0000022-reuse-scan
**Version:** 0.20.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-reuse.md](requirements/req-001-reuse.md) | A location shows the results of a wider scan that covers it |
| [req-002-shared-removal.md](requirements/req-002-shared-removal.md) | A move to the Trash updates every location that shares the results |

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
| Shared results | src/spacious/tests/ReuseScanTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/ScanModel.swift | 5a30258 | U1 |
| src/spacious/Model/FileNode.swift | f0406f0 | U1 |
| src/spacious/Model/Suggestions.swift | dba5a0e | U1 |
| src/spacious/Views/ResultsView.swift | 5a30258 | U1 |
| src/spacious/Views/MenuCommands.swift | 1dc98da | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model, src/spacious/Views, src/spacious/tests/ReuseScanTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | The user accepts results as old as the disk scan | they press Rescan |

## Open Questions

None.
