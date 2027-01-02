---
title: "ADR 0033: Find duplicates by content and protect one copy"
summary: "The app compares files by size, sample, and SHA-256, names clones, and never lets the user remove every copy."
status: "accepted"
component: "spacious"
version: "0.30.0"
---
# ADR-0033 - Find duplicates by content and protect one copy

**Feature:** 0000032-duplicates
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T07:34:30Z

## Context

A wrong match or a removal of every copy loses data. On APFS, a copy from Finder often shares its blocks with the original, so its removal frees nothing.

## Decision

- The app groups files by size, then by a sample of 32 KB, then by the SHA-256 digest of the whole content.
- It starts from the tree and reads a folder again where the scan folded items away.
- It asks macOS for the space that only one file uses, and shows that as the space to gain.
- It leaves out the Library, hidden folders, and system folders by default, and it never looks inside a bundle.
- One copy in each group stays out of the selection. Right before a move, the app checks the files again.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Match by name and size | Fast | Two files can differ and still match | A mistake costs data |
| Compare byte by byte | No digest | It reads each pair again | A digest reads each file once |
| Replace copies with links | Every path still works | A change in one file then changes the others | The user expects separate files |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A new type in `Model`, which reads file contents for the first time, and a sixth view |

## Consequences

**Positive:**
- The user removes real duplicates without a risk to the last copy.

**Negative:**
- The search takes time on a large folder.

**Risks:**
- A file can change between the check and the move. The Trash still holds it.

## Related ADRs

- ADR-0012, ADR-0019, ADR-0025
