---
title: "Requirement: REQ-002 - shared-removal"
summary: "A move to the Trash updates every location that shares the results."
status: "active"
version: "0.20.0"
---
# Requirement: REQ-002 - shared-removal

**Feature:** 0000022-reuse-scan
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I scan my disk once and then look at Home or Downloads without another wait.

## Functional Requirements
- Both locations drop the item and lower their sizes.

## Acceptance Criteria
- [ ] AC-1: Both trees
  - Given a disk scan and a location that shares its results
  - When the user moves an item to the Trash in either one
  - Then both show the new sizes
- [ ] AC-2: Gone folder
  - Given a location whose folder goes to the Trash
  - When the move ends
  - Then the location asks for a scan again

## Dependencies
- None
