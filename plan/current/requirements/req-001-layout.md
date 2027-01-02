---
title: "Requirement: REQ-001 - layout"
summary: "The areas match the sizes."
status: "active"
version: "0.27.0"
---
# Requirement: REQ-001 - layout

**Feature:** 0000029-treemap
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see several levels of a folder at once, so that I can spot a large item deep inside it.

## Functional Requirements
- The app splits the space of a folder between its items, biggest first.
- A folder with enough room shows its own items inside it.

## Acceptance Criteria
- [ ] AC-1: Size
  - Given a folder with items of known sizes
  - When the app lays them out
  - Then each area matches the share of its item
- [ ] AC-2: Inside
  - Given a folder that holds another folder
  - When the app lays them out
  - Then the inner items sit inside the area of their folder
- [ ] AC-3: Pointer
  - Given a point inside nested areas
  - When the app looks it up
  - Then it finds the deepest item

## Dependencies
- None
