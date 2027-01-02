---
title: "Requirement: REQ-002 - results"
summary: "Comparisons, rules, and reports are right."
status: "active"
version: "0.37.0"
---
# Requirement: REQ-002 - results

**Feature:** 0000039-review-fixes
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I trust that a command acts on what I see, so that I can free space without worry.

## Functional Requirements
- The last pick wins in a comparison.
- Exclusions cover each path and each search.

## Acceptance Criteria
- [ ] AC-1: Last pick
  - Given two quick picks
  - When both scans load
  - Then the second pick shows
- [ ] AC-2: Rules
  - Given rules for `/private/tmp` and `caf?`
  - When a scan or a search for duplicates runs
  - Then the items stay out
- [ ] AC-3: Reports
  - Given many folders, or a folder that refuses a read
  - When the user exports
  - Then the PDF names the largest folders, and the command fails

## Dependencies
- None
