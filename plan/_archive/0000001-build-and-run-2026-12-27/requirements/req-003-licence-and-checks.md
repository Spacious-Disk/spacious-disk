---
title: "Requirement: REQ-003 - licence-and-checks"
summary: "The repository holds an MIT licence and passes the prose check."
status: "active"
version: "0.1.0"
---
# Requirement: REQ-003 - licence-and-checks

**Feature:** 0000001-build-and-run
**Source:** US-003
**Priority:** must-have

## User Story

As a contributor, I find a licence and passing checks, so that I can use and change the code.

## Functional Requirements
- `LICENSE` holds the MIT text in the name of Martin Mayer.
- The prose check passes on every file in its scope.

## Acceptance Criteria
- [ ] AC-1: Licence
  - Given the repository root
  - When a contributor opens `LICENSE`
  - Then it holds the MIT text with `Copyright (c) 2026 Martin Mayer`
- [ ] AC-2: Prose check
  - Given the committed baseline
  - When CI runs `prose-check.mjs check`
  - Then the command exits 0

## Dependencies
- None
