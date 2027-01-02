---
title: "Requirement: REQ-002 - view"
summary: "A view shows the tally."
status: "active"
version: "0.28.0"
---
# Requirement: REQ-002 - view

**Feature:** 0000030-statistics
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see the space of each kind, extension, and age group, so that I know what to look for.

## Functional Requirements
- The view shows kinds, age groups, and a table of extensions.
- A click on a kind or an extension lists its largest files.

## Acceptance Criteria
- [ ] AC-1: Files
  - Given the user picks a kind
  - When the app opens the list
  - Then the list shows the large files of that kind
- [ ] AC-2: Shared
  - Given a location inside a wider scan
  - When the user opens the view
  - Then a note says that small files are missing

## Dependencies
- None
