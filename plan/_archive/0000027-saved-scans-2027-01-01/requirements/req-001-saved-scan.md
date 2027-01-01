---
title: "Requirement: REQ-001 - saved-scan"
summary: "The results of a scan survive a restart."
status: "active"
version: "0.25.0"
---
# Requirement: REQ-001 - saved-scan

**Feature:** 0000027-saved-scans
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I open the app and see my last scan, and a new scan shows me what changed.

## Functional Requirements
- The app saves the last scan of each location on this Mac.
- It folds items under 1 MB, so the file stays small.
- Only the user account can read the file.

## Acceptance Criteria
- [ ] AC-1: Restart
  - Given a finished scan
  - When a new window opens the same location
  - Then it shows the same sizes and the date of the scan
- [ ] AC-2: After a move
  - Given saved results
  - When the user moves an item to the Trash
  - Then the saved results lose the item
- [ ] AC-3: Damaged file
  - Given a file that the app can not read
  - When the location opens
  - Then it asks for a scan

## Dependencies
- None
