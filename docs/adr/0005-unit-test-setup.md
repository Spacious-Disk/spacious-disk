---
title: "ADR 0005: Test with Swift Testing and a macOS CI job"
summary: "Unit tests use Swift Testing beside the component, and a separate workflow runs them."
status: "accepted"
component: "spacious"
version: "0.3.0"
---
# ADR-0005 - Test with Swift Testing and a macOS CI job

**Feature:** 0000003-scanner-unit-tests
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T01:32:59Z

## Context

The app had no unit test, and CI ran on Linux only. SwiftUI needs macOS, so no CI job could build the app.

## Decision

- Unit tests use Swift Testing, which ships with Xcode.
- The tests live in `src/spacious/tests`, as the pack layout sets.
- A separate workflow, `.github/workflows/swift.yml`, builds and tests the app on a macOS runner.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| XCTest | Older and well known | More code for each test | Swift Testing covers every need here |
| A job inside `ravintio.yml` | One workflow file | The pack replaces that file on each update | An update would drop the job |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Gains a test target and a CI job |

## Consequences

**Positive:**
- CI catches a broken build before a merge.

**Negative:**
- Each pull request waits for a macOS runner.

**Risks:**
- A runner image could drop the Xcode version that the app needs.

## Related ADRs

- ADR-0004 - extends
