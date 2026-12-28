# Execution Plan - 0000016-disk-total

**Feature:** 0000016-disk-total
**Version:** 0.14.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-used-total.md](requirements/req-001-used-total.md) | A disk scan accounts for all the used space |
| [req-002-unknown-item.md](requirements/req-002-unknown-item.md) | The Unknown item is clear and safe |
| [req-003-used-and-available.md](requirements/req-003-used-and-available.md) | The app says Used and Available |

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
| The total, the item, and the terms | src/spacious/tests/DiskTotalTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/FileNode.swift | e860aac | U1 |
| src/spacious/Model/ScanModel.swift | e860aac | U1 |
| src/spacious/Views/ChartSlices.swift | ab26bf0 | U1 |
| src/spacious/Views/SidebarView.swift | 1dc98da | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model, src/spacious/Views, src/spacious/Theme/Palette.swift, src/spacious/tests/DiskTotalTests.swift | 1 | The docs describe the disk total | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | macOS reports the free space of the disk correctly | the Unknown item is too large or too small |

## Open Questions

None.
