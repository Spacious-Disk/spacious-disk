---
title: "Requirement: REQ-002 - act"
summary: "The user acts on the results."
status: "active"
version: "0.29.0"
---
# Requirement: REQ-002 - act

**Feature:** 0000031-scan-search
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I search the scan by name, size, kind, and age, so that I find what I want to remove.

## Functional Requirements
- The list offers the same commands as the other lists.
- If a folder and an item inside it are both selected, the app moves the folder once.

## Acceptance Criteria
- [ ] AC-1: Overlap
  - Given a folder and a file inside it
  - When the user moves both to the Trash
  - Then the app moves the folder and reports no error
- [ ] AC-2: Place
  - Given a result
  - When the user picks Show in Folders
  - Then the Folders view opens the folder that holds it

## Dependencies
- None
