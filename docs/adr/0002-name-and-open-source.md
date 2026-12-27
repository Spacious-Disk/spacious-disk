---
title: "ADR 0002: Name the app Spacious Disk and release it under MIT"
summary: "The app takes the name Spacious Disk, the MIT licence, and a repository in its own GitHub organisation."
status: "accepted"
component: "spacious"
version: "0.1.0"
---
# ADR-0002 - Name the app Spacious Disk and release it under MIT

**Feature:** 0000001-build-and-run
**Component:** spacious
**Decided by:** human
**Date:** 2026-12-27T17:32:16Z

## Context

The human wants an open source project. Other products already use the name Spacious, and another account holds it on GitHub.

## Decision

- The app takes the name Spacious Disk.
- The code takes the MIT licence in the name of Martin Mayer.
- The repository is `Spacious-Disk/spacious-disk`. It stays private until the human approves making it public.
- The folder `src/spacious` keeps its name.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Spacious | No rename | Other products use it | Hard to find in a search |
| Spaciosity | The agent found no existing use | Says less about the app | The human chose Spacious Disk |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | The display name, bundle ID, and docs change |

## Consequences

**Positive:**
- The name says what the app does.

**Negative:**
- The folder name and the app name differ.

**Risks:**
- A public release also publishes the North Star pack. The human must hold the right to publish it.

## Revision

2026-12-27T17:35:53Z: the human made the repository public before the first build. This replaces the private start in the Decision section.
