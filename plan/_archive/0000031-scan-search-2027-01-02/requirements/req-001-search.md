---
title: "Requirement: REQ-001 - search"
summary: "The app finds items anywhere in the scan."
status: "active"
version: "0.29.0"
---
# Requirement: REQ-001 - search

**Feature:** 0000031-scan-search
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I search the scan by name, size, kind, and age, so that I find what I want to remove.

## Functional Requirements
- The search matches a name with plain text, wildcards, or a regular expression.
- The user can narrow it to files or folders, a smallest size, a kind, and an age.

## Acceptance Criteria
- [ ] AC-1: Match
  - Given a scan with nested items
  - When the user searches
  - Then the list holds each match, biggest first
- [ ] AC-2: Pattern
  - Given a pattern that is not valid
  - When the user types it
  - Then the view names the problem
- [ ] AC-3: Folded
  - Given a folder with folded items
  - When the user searches
  - Then a note gives the number of items that the scan did not keep

## Dependencies
- None
