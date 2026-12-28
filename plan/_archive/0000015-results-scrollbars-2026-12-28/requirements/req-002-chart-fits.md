---
title: "Requirement: REQ-002 - chart-fits"
summary: "The chart stays usable in a short window."
status: "active"
version: "0.13.0"
---
# Requirement: REQ-002 - chart-fits

**Feature:** 0000015-results-scrollbars
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see the whole results window after any scan, so that I can scroll the list and use the sidebar.

## Functional Requirements
- The chart card scrolls if the window is too short for it.

## Acceptance Criteria
- [ ] AC-1: Short window
  - Given the smallest window size
  - When the Folders view appears
  - Then the chart card ends inside the window
- [ ] AC-2: Tall window
  - Given the default window size without skipped folders
  - When the Folders view appears
  - Then the chart card looks as before

## Dependencies
- REQ-001
