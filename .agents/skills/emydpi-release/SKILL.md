---
name: emydpi-release
description: Prepare and verify EMYDPI release artifacts, platform versions, and SHA-256 checksums. Use for EMYDPI packaging and release preparation.
---

# EMYDPI release preparation

1. Inspect `CHANGELOG.md`, `README.md`, platform version declarations, `macos/build.sh`, and existing workflows. Determine the requested version and target platforms from the task.
2. Run applicable tests on their supported platforms. Record actual results and any missing platform coverage.
3. Build or package only the requested targets. macOS DMGs require macOS tooling and architecture-specific builds. Keep beta status and signing or notarization limitations accurate.
4. Inspect each archive in a temporary directory. Exclude logs, cached DNS or strategy files, credentials, `node_modules`, and development-only skills. Verify the packaged files match the intended source.
5. Compute SHA-256 for the final artifacts and compare with `SHA256SUMS.txt`. Check filenames, release links, and changelog consistency.

Report artifact paths, hashes, and verification gaps. Publishing, tagging, or pushing requires user authorization for the specific external action.
