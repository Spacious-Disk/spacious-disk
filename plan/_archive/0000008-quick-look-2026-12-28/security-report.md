---
title: "Security Report - 0000008-quick-look"
summary: "Security review of the Quick Look preview."
status: "active"
version: "0.8.0"
---
# Security Report - 0000008-quick-look

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A preview makes macOS open an untrusted file | `src/spacious/Views/QuickLook.swift` | Low | Accepted in ADR-0011. macOS runs the preview in a sandbox, and the user asks for each one. |

## Areas reviewed

- **Injection points:** none added.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the preview uses only paths from the scan.
- **Dependency risk:** none added.
- **Data exposure:** none. The panel stays on this Mac.

## Risk register

- R-001: still open. macOS decides when it downloads a file.
