---
name: emydpi-cross-platform-tests
description: Select and verify EMYDPI regression tests for Windows, Linux, and macOS changes. Use when testing changes across the project's platform implementations.
---

# EMYDPI cross-platform tests

Map changed behavior to the Windows C#/PowerShell implementation, shared Python engine, and macOS Swift UI as applicable. Inspect `.github/workflows/checks.yml` and `.github/workflows/macos.yml` for the current CI environment.

- Windows PowerShell tests include `tests/tls-flight.ps1`, `tests/gui-log.ps1`, `tests/wattpad.ps1`, and `tests/relay-memory.ps1 -Connections 16`. Run each in a separate Windows PowerShell process.
- `tests/tls-flight-live.ps1` uses PowerShell 7 and a TLS 1.3-capable OS. Check prerequisites before running it.
- On Linux, run `bash -n linux/emydpi.sh` and `python3 -m py_compile linux/emydpi.py`. Compilation checks syntax only.
- On macOS, run `PYTHONPATH=linux python3 macos/test_engine.py` and `PYTHONPATH=linux python3 macos/test_proxy.py`. The macOS workflow also builds and smoke-tests the app.

Use isolated local fixtures when possible. Tests that install services, alter system DNS or hosts, or contact live services need appropriate authorization and an isolated environment. Report skipped platform tests and the reason. Add focused regression coverage when changing behavior.
