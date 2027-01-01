# Execution Plan - 0000020-disk-first

**Feature:** 0000020-disk-first
**Version:** 0.18.0
**Status:** active

## Active Skills

None.

## Functional Requirements Directory

| File | Requirement |
|------|------------|
| [req-001-disk-first.md](requirements/req-001-disk-first.md) | A new window opens on the startup disk |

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
| First location and disk name | src/spacious/tests/DiskFirstTests.swift (new) | U1 |

## Branch-point reads

| File | Commit read | Unit |
|------|-------------|------|
| src/spacious/Model/ScanModel.swift | 89e35dc | U1 |
| src/spacious/Model/FileNode.swift | 89e35dc | U1 |
| src/spacious/Views/ContentView.swift | 7f92687 | U1 |
| src/spacious/Views/SidebarView.swift | dba5a0e | U1 |

## Concurrency plan

| Unit | Depends on | Writes | Batch | Sequential reason | Shared resources |
|------|-----------|--------|-------|-------------------|------------------|
| U1 | none | src/spacious/Model, src/spacious/Views, src/spacious/tests/DiskFirstTests.swift | 1 | The docs describe the change | none |
| U2 living docs | U1 | README.md, HANDOFF.md, docs/, product.yml, src/spacious/component.yml, SpaciousDisk.xcodeproj | 2 | The docs record the finished change | none |

## Assumptions

| ID | Assumption | Impact if Wrong |
|----|-----------|----------------|
| A-001 | Most people want to start with the whole disk | they click Home first |

## Open Questions

None.
