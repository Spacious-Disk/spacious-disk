---
title: "Requirement: REQ-002 - unknown-item"
summary: "The Unknown item is clear and safe."
status: "active"
version: "0.14.0"
---
# Requirement: REQ-002 - unknown-item

**Feature:** 0000016-disk-total
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see all the used space on a disk, so that I know how much the scan can't explain.

## Functional Requirements
- The chart and the list show the Unknown item with its own look.
- The app offers no action for it.

## Acceptance Criteria
- [ ] AC-1: Chart
  - Given a disk scan with unknown space
  - When the results appear
  - Then the Unknown item has its own segment, whatever its size
- [ ] AC-2: No action
  - Given the Unknown item
  - When the user selects it
  - Then the app can't open it, show it in Finder, or move it to the Trash

## Dependencies
- REQ-001
