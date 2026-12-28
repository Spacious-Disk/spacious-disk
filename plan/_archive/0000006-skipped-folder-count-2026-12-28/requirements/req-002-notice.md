---
title: "Requirement: REQ-002 - notice"
summary: "The results show the count and how to grant access."
status: "active"
version: "0.6.0"
---
# Requirement: REQ-002 - notice

**Feature:** 0000006-skipped-folder-count
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see how many folders the scan could not read, so that I know if the totals are too low.

## Functional Requirements
- The results show a notice when the count is above 0.
- The notice opens the Full Disk Access settings.

## Acceptance Criteria
- [ ] AC-1: Text
  - Given a count of 0, 1, or more
  - When the app builds the notice text
  - Then it shows nothing for 0 and uses the right plural otherwise
- [ ] AC-2: Notice
  - Given results with a count
  - When the agent renders the notice
  - Then it shows the count and the button

## Dependencies
- REQ-001
