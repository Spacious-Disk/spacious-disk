---
title: "Requirement: REQ-002 - trash"
summary: "`⌘⌫` moves the selection to the Trash."
status: "active"
version: "0.11.0"
---
# Requirement: REQ-002 - trash

**Feature:** 0000011-menu-commands
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I find each command and its shortcut in the menu bar, so that I can work from the keyboard.

## Functional Requirements
- The File menu offers **Move to Trash** with `⌘⌫`.
- The command works in all three views.

## Acceptance Criteria
- [ ] AC-1: Shortcut
  - Given a selected item
  - When the agent sends `⌘⌫` to the real menu
  - Then the app asks before it moves the item
- [ ] AC-2: No selection
  - Given no selected item
  - When the user opens the menu
  - Then the command is grey

## Dependencies
- REQ-001
