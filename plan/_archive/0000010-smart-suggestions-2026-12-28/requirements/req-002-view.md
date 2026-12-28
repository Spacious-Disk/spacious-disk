---
title: "Requirement: REQ-002 - view"
summary: "The results show the suggestions with a note on each group."
status: "active"
version: "0.10.0"
---
# Requirement: REQ-002 - view

**Feature:** 0000010-smart-suggestions
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see large items that people often remove, so that I can free space with less searching.

## Functional Requirements
- The results have a **Suggestions** view with the groups, their sizes, and a note.
- A move to the Trash asks first, as in the other views.

## Acceptance Criteria
- [ ] AC-1: Removal
  - Given a suggested item
  - When the user moves it to the Trash
  - Then the item leaves the view, and the totals drop
- [ ] AC-2: Nothing preselected
  - Given a new scan
  - When the user opens the view
  - Then the app has selected no item
- [ ] AC-3: View
  - Given results with suggestions
  - When the agent renders the view
  - Then it shows the groups, sizes, and notes

## Dependencies
- REQ-001
