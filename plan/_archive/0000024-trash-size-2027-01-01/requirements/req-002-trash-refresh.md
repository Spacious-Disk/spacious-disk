---
title: "Requirement: REQ-002 - trash-refresh"
summary: "The size follows what the user does in Finder."
status: "active"
version: "0.22.0"
---
# Requirement: REQ-002 - trash-refresh

**Feature:** 0000024-trash-size
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see how much the Trash holds, so that I remember to empty it.

## Functional Requirements
- The app measures the Trash again when the user comes back to it.

## Acceptance Criteria
- [ ] AC-1: After emptying
  - Given an empty Trash
  - When the user comes back to the app
  - Then the size drops to zero, and the total goes down
- [ ] AC-2: Closed Trash
  - Given a Trash that the app can not read
  - When the user comes back to the app
  - Then the app keeps its last figure

## Dependencies
- REQ-001
