# Execution Plan - 0000021-skipped-folders

**Feature:** 0000021-skipped-folders
**Version:** 0.19.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-skipped-list.md](requirements/req-001-skipped-list.md) | The results name the folders that the scan skipped |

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
| Paths and groups | src/spacious/tests/SkippedFoldersTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/DiskScanner.swift | 3080017 | U1 |
| src/spacious/Model/ScanModel.swift | f0406f0 | U1 |
| src/spacious/Views/AccessNotice.swift | 89e35dc | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model, src/spacious/Views, src/spacious/tests/SkippedFoldersTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | macOS keeps its error codes for both cases | a folder lands in the wrong group |

## Open Questions

None.
