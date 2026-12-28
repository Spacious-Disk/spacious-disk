---
title: "Requirement: REQ-001 - find"
summary: "The app finds large items that people often remove."
status: "active"
version: "0.10.0"
---
# Requirement: REQ-001 - find

**Feature:** 0000010-smart-suggestions
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see large items that people often remove, so that I can free space with less searching.

## Functional Requirements
- The app searches the results of the scan for the five groups.
- An item needs at least 50 MB. A download also needs an age of 180 days.
- A `node_modules` folder needs a `package.json` and a lock file beside it.

## Acceptance Criteria
- [ ] AC-1: Five groups
  - Given a home folder with one item for each group
  - When the app searches the results
  - Then each item lands in its group, and the biggest group comes first
- [ ] AC-2: Limits
  - Given small items, new downloads, and a global `node_modules` folder
  - When the app searches the results
  - Then it suggests none of them
- [ ] AC-3: Other locations
  - Given a scan of Downloads, of Macintosh HD, or of a project
  - When the app searches the results
  - Then it finds the groups that the scan covers

## Dependencies
- None
