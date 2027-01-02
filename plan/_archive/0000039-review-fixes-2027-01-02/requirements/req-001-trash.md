---
title: "Requirement: REQ-001 - trash"
summary: "A move to the Trash matches what the user sees."
status: "active"
version: "0.37.0"
---
# Requirement: REQ-001 - trash

**Feature:** 0000039-review-fixes
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I trust that a command acts on what I see, so that I can free space without worry.

## Functional Requirements
- A hidden row never takes part in a command.
- Each list, size, and saved scan follows a move.

## Acceptance Criteria
- [ ] AC-1: Collapsed row
  - Given a selected item in an open folder of the details
  - When the user closes the folder and deletes
  - Then the app asks for nothing
- [ ] AC-2: Partial move
  - Given a move where some items fail
  - When the app restarts
  - Then the moved items stay gone
- [ ] AC-3: Removed folder
  - Given an open folder that another view moves to the Trash
  - When the user returns to Folders
  - Then the view shows the top folder

## Dependencies
- None
