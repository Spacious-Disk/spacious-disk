---
title: "Requirement: REQ-001 - count"
summary: "The scan counts folders that it cannot read."
status: "active"
version: "0.6.0"
---
# Requirement: REQ-001 - count

**Feature:** 0000006-skipped-folder-count
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see how many folders the scan could not read, so that I know if the totals are too low.

## Functional Requirements
- The scan counts each folder that exists and refuses a read.
- The count belongs to the results on screen.

## Acceptance Criteria
- [ ] AC-1: Locked folders
  - Given a folder with two locked folders at different depths
  - When a scan runs
  - Then the count is 2
- [ ] AC-2: Clean scan
  - Given a folder that the scan can read
  - When a scan runs
  - Then the count is 0
- [ ] AC-3: Rescan
  - Given results with a count
  - When the user stops a new scan
  - Then the old count stays with the old results

## Dependencies
- None
