---
title: "Requirement: REQ-001 - preview"
summary: "The spacebar previews the selected items."
status: "active"
version: "0.8.0"
---
# Requirement: REQ-001 - preview

**Feature:** 0000008-quick-look
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I press the spacebar to preview a selected file, so that I know what it is before I remove it.

## Functional Requirements
- The spacebar opens the panel for the selected items, and closes it again.
- The panel follows the selection.

## Acceptance Criteria
- [ ] AC-1: Toggle
  - Given selected items
  - When the user presses the spacebar twice
  - Then the panel opens on the first item and then closes
- [ ] AC-2: Follow
  - Given an open panel
  - When the selection changes
  - Then the panel shows the new item, or closes if there is none
- [ ] AC-3: Panel
  - Given a temporary text file
  - When the agent opens the preview
  - Then macOS shows the Quick Look panel

## Dependencies
- None
