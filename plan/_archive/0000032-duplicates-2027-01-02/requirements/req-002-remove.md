---
title: "Requirement: REQ-002 - remove"
summary: "A removal always leaves one copy."
status: "active"
version: "0.30.0"
---
# Requirement: REQ-002 - remove

**Feature:** 0000032-duplicates
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I find files with the same content, so that I can remove the extra copies and keep one.

## Functional Requirements
- The user can not select every copy in a group.
- Before a move, the app checks that no selected file has changed and that the copy to keep still exists.

## Acceptance Criteria
- [ ] AC-1: Last copy
  - Given a group with one copy left to select
  - When the user tries to select it
  - Then the app refuses
- [ ] AC-2: Changed
  - Given a file that changed after the search
  - When the user moves the selection
  - Then the app leaves that file alone and says so

## Dependencies
- None
