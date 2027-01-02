---
title: "Requirement: REQ-001 - rules"
summary: "A scan skips what the rules name."
status: "active"
version: "0.34.0"
---
# Requirement: REQ-001 - rules

**Feature:** 0000036-exclusions
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I list folders and names to leave out, so that a scan is faster and shows what matters to me.

## Functional Requirements
- A rule is a folder path or a name with wildcards.
- The user edits the rules in the settings and in the menu of a folder.

## Acceptance Criteria
- [ ] AC-1: Names
  - Given rules `node_modules` and `*.tmp`
  - When a scan runs
  - Then no result holds such an item, at any level
- [ ] AC-2: Path
  - Given a rule with the path of one folder
  - When a scan runs
  - Then only that folder stays out
- [ ] AC-3: Notice
  - Given a scan that left items out
  - When the results show
  - Then a notice gives their number, also after a restart

## Dependencies
- None
