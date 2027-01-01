---
title: "Requirement: REQ-001 - filter"
summary: "The user narrows the largest files by name, kind, and age."
status: "active"
version: "0.24.0"
---
# Requirement: REQ-001 - filter

**Feature:** 0000026-file-filter
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I narrow the list to old videos, so that I find files I no longer need.

## Functional Requirements
- The filter covers the files that the scan kept.
- The three parts of the filter work together.
- Only visible files react to a command.

## Acceptance Criteria
- [ ] AC-1: Each part
  - Given files of several kinds and ages
  - When the user sets one part of the filter
  - Then only matching files stay
- [ ] AC-2: Together
  - Given a filter with a name, a kind, and an age
  - When the app applies it
  - Then a file stays only if it matches all three
- [ ] AC-3: Hidden files
  - Given a selected file that no longer matches
  - When the user moves the selection to the Trash
  - Then the hidden file stays where it is

## Dependencies
- None
