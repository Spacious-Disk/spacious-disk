---
title: "Requirement: REQ-001 - reuse"
summary: "A location shows the results of a wider scan that covers it."
status: "active"
version: "0.20.0"
---
# Requirement: REQ-001 - reuse

**Feature:** 0000022-reuse-scan
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I scan my disk once and then look at Home or Downloads without another wait.

## Functional Requirements
- A location uses the newest finished scan that covers its folder.
- The results say which scan they come from.
- A rescan reads the location again.

## Acceptance Criteria
- [ ] AC-1: Results at once
  - Given a finished scan of a folder
  - When the user picks a location inside it
  - Then the location shows its part of the results
- [ ] AC-2: Newest wins
  - Given a location with an older scan of its own
  - When a wider scan ends later
  - Then the next visit shows the newer results
- [ ] AC-3: Top folder
  - Given a location that shows a part of a wider scan
  - When the user goes up
  - Then the location stops at its own folder

## Dependencies
- None
