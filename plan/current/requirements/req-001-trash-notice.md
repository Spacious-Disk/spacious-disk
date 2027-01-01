---
title: "Requirement: REQ-001 - trash-notice"
summary: "The results show the size of the Trash and open it in Finder."
status: "active"
version: "0.22.0"
---
# Requirement: REQ-001 - trash-notice

**Feature:** 0000024-trash-size
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see how much the Trash holds, so that I remember to empty it.

## Functional Requirements
- A scan that covers the Trash gives its size.
- A move to the Trash raises that size.
- The app never empties the Trash.

## Acceptance Criteria
- [ ] AC-1: Size
  - Given a scan that covers the Trash
  - When the scan ends
  - Then the app knows the size of the Trash
- [ ] AC-2: After a move
  - Given a finished scan
  - When the user moves an item to the Trash
  - Then the Trash grows by the size of the item, and the total stays

## Dependencies
- None
