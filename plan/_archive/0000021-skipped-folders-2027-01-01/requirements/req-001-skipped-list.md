---
title: "Requirement: REQ-001 - skipped-list"
summary: "The results name the folders that the scan skipped."
status: "active"
version: "0.19.0"
---
# Requirement: REQ-001 - skipped-list

**Feature:** 0000021-skipped-folders
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see which folders the scan skipped, so that I know whether more access would help.

## Functional Requirements
- The scan keeps the path of each skipped folder, up to 5,000.
- The list has one group for privacy blocks and one for folders that belong to somebody else.
- The notice has a button that opens the list.

## Acceptance Criteria
- [ ] AC-1: Paths
  - Given a scan with two closed folders
  - When the scan ends
  - Then the results hold both paths
- [ ] AC-2: Groups
  - Given one privacy block and one closed folder
  - When the scan reads both errors
  - Then each folder lands in the right group
- [ ] AC-3: Limit
  - Given more skipped folders than the limit
  - When the scan ends
  - Then the count covers them all, and the list stops at the limit

## Dependencies
- None
