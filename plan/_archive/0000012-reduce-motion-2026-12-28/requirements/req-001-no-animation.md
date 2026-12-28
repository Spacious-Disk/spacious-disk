---
title: "Requirement: REQ-001 - no-animation"
summary: "Reduce Motion stops every animation in the app."
status: "active"
version: "0.12.0"
---
# Requirement: REQ-001 - no-animation

**Feature:** 0000012-reduce-motion
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user with Reduce Motion on, I see changes without movement, so that the app is comfortable to use.

## Functional Requirements
- One rule at the top of each window stops all animations below it.
- The app follows the system setting.

## Acceptance Criteria
- [ ] AC-1: Rule
  - Given a view below the rule
  - When a change asks for an animation
  - Then the view gets none with Reduce Motion on, and gets it otherwise
- [ ] AC-2: Real steps
  - Given the real welcome, chart, and list views
  - When the agent counts the steps of an animation
  - Then there are none with the rule on
- [ ] AC-3: Coverage
  - Given the source
  - When the agent reads each window
  - Then the main window and the settings both have the rule

## Dependencies
- None
