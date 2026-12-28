---
title: "Requirement: REQ-001 - hit-test"
summary: "The app finds the segment under a point."
status: "active"
version: "0.7.0"
---
# Requirement: REQ-001 - hit-test

**Feature:** 0000007-chart-hover-selection
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I point at a chart segment and see its row, so that I can link the chart to the list.

## Functional Requirements
- The app turns a point on the chart into a segment.
- A point in the hole or outside the ring has no segment.

## Acceptance Criteria
- [ ] AC-1: Angles
  - Given a folder with known sizes
  - When a test asks for points around the ring
  - Then each point gives the right segment
- [ ] AC-2: Empty areas
  - Given the same chart
  - When a test asks for the centre and the corners
  - Then the app finds no segment
- [ ] AC-3: Drawn chart
  - Given a rendered chart
  - When the agent compares the colour at many points
  - Then each colour matches the segment that the maths gives

## Dependencies
- None
