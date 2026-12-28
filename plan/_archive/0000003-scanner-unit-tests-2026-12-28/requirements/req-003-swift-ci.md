---
title: "Requirement: REQ-003 - swift-ci"
summary: "CI builds and tests the app on macOS."
status: "active"
version: "0.3.0"
---
# Requirement: REQ-003 - swift-ci

**Feature:** 0000003-scanner-unit-tests
**Source:** US-003
**Priority:** must-have

## User Story

As a contributor, I see a macOS build in CI, so that a broken build cannot merge.

## Functional Requirements
- A workflow runs `swift build` and `swift test` on a macOS runner.

## Acceptance Criteria
- [ ] AC-1: CI job
  - Given a pull request into `main`
  - When CI runs
  - Then the macOS job builds the app and passes each unit test

## Dependencies
- REQ-001
