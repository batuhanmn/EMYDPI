# EMYDPI project guidance

The project uses Codex skills under `.agents/skills`. Apply relevant skills to the requested task and follow the user's scope.

- Preserve existing and uncommitted code. The upstream TDD skill's advice to delete code does not authorize deleting existing work. Use a focused regression test and a minimal change.
- The upstream differential review skill references a separate reviewer agent. If that agent is unavailable or delegation is not authorized, review locally and report the limitation when relevant.
- Use platform-appropriate tests. System installation and changes to hosts, DNS, firewall, or services need authorization for the specific action.
