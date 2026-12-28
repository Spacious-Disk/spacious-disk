---
title: "Requirement: REQ-002 - link"
summary: "The chart and the list highlight the same item."
status: "active"
version: "0.7.0"
---
# Requirement: REQ-002 - link

**Feature:** 0000007-chart-hover-selection
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I point at a chart segment and see its row, so that I can link the chart to the list.

## Functional Requirements
- A segment under the pointer lights up its row.
- A row under the pointer lights up its segment, or the grey segment for a small item.

## Acceptance Criteria
- [ ] AC-1: Row to segment
  - Given a folder with ten items
  - When a test asks for the segment of each row
  - Then the first eight have their own, and the other two share the grey one
- [ ] AC-2: Priority
  - Given a selected row and another item under the pointer
  - When the chart picks a segment
  - Then the item under the pointer wins

## Dependencies
- REQ-001
