---
title: "Requirement: REQ-001 - find"
summary: "The app finds files with the same content."
status: "active"
version: "0.30.0"
---
# Requirement: REQ-001 - find

**Feature:** 0000032-duplicates
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I find files with the same content, so that I can remove the extra copies and keep one.

## Functional Requirements
- The app compares sizes first, then a sample, then the whole content.
- It leaves out hard links, files in the cloud, bundles, and folders that the user can not change.
- It leaves out the Library, hidden folders, and system folders, unless the user includes them.

## Acceptance Criteria
- [ ] AC-1: Content
  - Given files with equal and different content
  - When the search ends
  - Then only the equal ones form a group
- [ ] AC-2: Folded
  - Given a crowded folder
  - When the search ends
  - Then the group holds its small files too
- [ ] AC-3: Shared
  - Given a clone of a file
  - When the search ends
  - Then the app says that its removal frees no space

## Dependencies
- None
