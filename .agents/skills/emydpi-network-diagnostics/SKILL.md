---
name: emydpi-network-diagnostics
description: Diagnose EMYDPI connection reports, TLS failures, DNS resolution, and proxy behavior across Windows, Linux, and macOS. Use for EMYDPI connectivity investigations.
---

# EMYDPI network diagnostics

1. Establish the affected platform, version, selected services, network, and failing step. Separate browser access, HTTP responses, and desktop-client startup.
2. Trace the relevant path through `emydpi-proxy.cs`, `emydpi.ps1`, `linux/emydpi.py`, or `macos/engine.py`. Check service selection, DNS, SNI parsing, TLS negotiation, and relay behavior as applicable.
3. Correlate timestamps and error codes. Treat a reset as evidence of a connection failure, without attributing it to an ISP unless the evidence supports that conclusion.
4. Prefer existing local tests in `tests/` and `macos/` before live checks. Distinguish a successful TLS handshake from a valid HTTP response and from a successful login or update.
5. Report what was verified, on which network, and what remains unverified. Redact tokens, account identifiers, and private addresses from shared diagnostics.

Do not change the machine's hosts file, DNS, firewall, or installed services as part of a read-only investigation. Installation or system changes require authorization for that action.
