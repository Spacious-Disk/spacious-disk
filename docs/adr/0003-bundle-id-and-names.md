---
title: "ADR 0003: Set the bundle ID and keep the target name"
summary: "The bundle ID is io.github.spacious-disk.SpaciousDisk, and the Swift target stays Spacious."
status: "accepted"
component: "spacious"
version: "0.1.0"
---
# ADR-0003 - Set the bundle ID and keep the target name

**Feature:** 0000001-build-and-run
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-27T17:41:47Z

## Context

ADR-0002 names the app Spacious Disk. The build script used the placeholder ID `com.example.spacious`. The system ties preferences and Full Disk Access to the bundle ID, so the first release needs a permanent ID.

## Decision

- The bundle ID is `io.github.spacious-disk.SpaciousDisk`.
- The bundle is `Spacious Disk.app`, and the `WindowGroup` title is Spacious Disk.
- The Swift package, target, and executable stay `Spacious`.
- The app version, `CFBundleShortVersionString`, is 0.1.0.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| `com.spaciousdisk.app` | Short | Implies a domain that the project does not own | Another party could own the domain |
| Rename the target too | One name everywhere | Changes the module for no visible gain | The north star limits the rename to the display name, the bundle ID, and the docs |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | The build script and the `WindowGroup` title change |

## Consequences

**Positive:**
- The ID matches the project's GitHub organisation.

**Negative:**
- `swift run` shows the process as Spacious.

**Risks:**
- A new ID after a release would reset each user's preferences.

## Related ADRs

- ADR-0002 - extends
