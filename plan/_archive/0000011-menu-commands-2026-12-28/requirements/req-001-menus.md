---
title: "Requirement: REQ-001 - menus"
summary: "The File and View menus drive the front window."
status: "active"
version: "0.11.0"
---
# Requirement: REQ-001 - menus

**Feature:** 0000011-menu-commands
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I find each command and its shortcut in the menu bar, so that I can work from the keyboard.

## Functional Requirements
- The File menu offers **Scan Folder…**, **Scan** or **Rescan**, and **Stop**.
- The View menu offers the three views and **Enclosing Folder**.

## Acceptance Criteria
- [ ] AC-1: State
  - Given a window with no scan, a scan, or results
  - When the user opens a menu
  - Then only the commands that apply are on
- [ ] AC-2: Shortcuts
  - Given a window with results
  - When the agent sends each shortcut to the real menu
  - Then the window reacts
- [ ] AC-3: One owner
  - Given the source
  - When the agent searches for each shortcut
  - Then one control owns it

## Dependencies
- None
