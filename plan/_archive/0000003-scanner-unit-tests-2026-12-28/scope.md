---
title: "Scope - 0000003-scanner-unit-tests"
summary: "What the first unit tests cover."
status: "active"
version: "0.3.0"
---
# Scope - 0000003-scanner-unit-tests

**Feature:** 0000003-scanner-unit-tests
**Version:** 0.3.0

## In Scope

- Unit tests for `DiskScanner`
- Unit tests for `FileNode.applyRemoval`, and the fix for its counts and sizes
- A macOS CI job

## Out of Scope

- View tests
- Any test that moves a file to the Trash

## Deferred

- Scan speed and memory targets, to 0000004. They block no work here.
- The number in the name of an aggregate entry. It stays fixed after a removal, and it blocks nothing.
