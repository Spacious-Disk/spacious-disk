---
title: "Requirement: REQ-001 - tally"
summary: "The scan counts every file by extension and age."
status: "active"
version: "0.28.0"
---
# Requirement: REQ-001 - tally

**Feature:** 0000030-statistics
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see the space of each kind, extension, and age group, so that I know what to look for.

## Functional Requirements
- The scanner adds each file to a tally.
- A bundle counts as one file when the scan treats it as a single item.

## Acceptance Criteria
- [ ] AC-1: All files
  - Given a crowded folder with folded items
  - When the scan ends
  - Then the tally holds every file
- [ ] AC-2: Age
  - Given files with different dates
  - When the scan ends
  - Then each one counts in its age group
- [ ] AC-3: Restart
  - Given a saved scan
  - When the app loads it
  - Then the tally comes back

## Dependencies
- None
