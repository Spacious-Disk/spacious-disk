---
title: "Requirement: REQ-001 - content-fits"
summary: "The results stay inside the window."
status: "active"
version: "0.13.0"
---
# Requirement: REQ-001 - content-fits

**Feature:** 0000015-results-scrollbars
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see the whole results window after any scan, so that I can scroll the list and use the sidebar.

## Functional Requirements
- The detail view never asks for more height than the window has.

## Acceptance Criteria
- [ ] AC-1: Lists
  - Given a scan that skipped folders
  - When the user opens each of the three views
  - Then the list and its scrollbar stay inside the window
- [ ] AC-2: Sidebar
  - Given the same scan
  - When the results appear
  - Then the split view is as tall as the window
- [ ] AC-3: Notice
  - Given the same scan
  - When the results appear
  - Then the notice shows its full text

## Dependencies
- None
