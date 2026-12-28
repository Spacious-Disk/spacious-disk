---
title: "Requirement: REQ-001 - scan-model"
summary: "Tests cover the scan lifecycle, navigation, and removals."
status: "active"
version: "0.4.0"
---
# Requirement: REQ-001 - scan-model

**Feature:** 0000004-verification-checklist
**Source:** US-001
**Priority:** must-have

## User Story

As a contributor, I run tests for the scan lifecycle, navigation, and removals, so that a change cannot break them unseen.

## Functional Requirements
- `ScanModel` accepts a move function, and uses the Trash by default.
- No test moves a file to the real Trash.

## Acceptance Criteria
- [ ] AC-1: Lifecycle
  - Given a temporary folder
  - When a test starts, stops, and repeats a scan
  - Then the phase, the counts, and the earlier results stay correct
- [ ] AC-2: Navigation
  - Given a finished scan
  - When a test opens folders and goes back
  - Then the current folder and the direction are correct
- [ ] AC-3: Removal
  - Given a move function that succeeds or fails
  - When `moveToTrash` runs
  - Then a moved item leaves both lists and a failed one stays

## Dependencies
- None
