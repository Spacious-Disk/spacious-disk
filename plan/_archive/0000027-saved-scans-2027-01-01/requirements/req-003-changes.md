---
title: "Requirement: REQ-003 - changes"
summary: "A new scan shows what changed since the last one."
status: "active"
version: "0.25.0"
---
# Requirement: REQ-003 - changes

**Feature:** 0000027-saved-scans
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I open the app and see my last scan, and a new scan shows me what changed.

## Functional Requirements
- A row shows a change of 10 MB or more.
- If the app can not be sure about a change, it shows none.

## Acceptance Criteria
- [ ] AC-1: Growth
  - Given a scan and a folder that grows by 12 MB
  - When the user scans again
  - Then the row of the folder shows the growth
- [ ] AC-2: New item
  - Given a large file that the last scan did not hold
  - When the user scans again
  - Then the row shows its full size as growth

## Dependencies
- None
