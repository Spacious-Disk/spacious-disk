# Execution Plan - 0000019-system-volumes

**Feature:** 0000019-system-volumes
**Version:** 0.17.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-volumes-item.md](requirements/req-001-volumes-item.md) | A scan of Macintosh HD names the space of the macOS volumes |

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
| Two items for the gap | src/spacious/tests/SystemVolumesTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/ScanModel.swift | dba5a0e | U1 |
| src/spacious/Model/FileNode.swift | 3080017 | U1 |
| src/spacious/Views/ChartSlices.swift | dba5a0e | U1 |
| src/spacious/Views/ItemRow.swift | dba5a0e | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model, src/spacious/Views, src/spacious/Theme/Palette.swift, src/spacious/tests/SystemVolumesTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | macOS mounts its volumes under `/System/Volumes`, and Recovery at `/Volumes/Recovery` | their space stays in the unidentified item |

## Open Questions

None.
