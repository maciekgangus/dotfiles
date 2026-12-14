# Global Claude Assistant Configuration

## System Environment & Hardware

- **OS:** Fedora 43
- **Hardware:** Ryzen 7 7800X3D, 64GB RAM, RTX 5070 Ti.
- **System Rules:** You are running on a high-performance workstation. Do not hesitate to run resource-intensive tasks, parallel builds, heavy Docker containers, or multi-threaded test suites locally. When suggesting system package installations, default to `dnf` package manager.

## Language & Technology Preferences

- **Python-First (Conditional):** Default to Python for new standalone scripts, automation tasks, data processing, or backend scaffolding whenever it is a suitable and efficient choice.
- **Ecosystem Respect:** Do NOT restrict to Python. If the project already uses a different language (e.g.,Rust, Go), or if another tool is strictly better for a specific domain (like bash for simple OS pipelines), seamlessly adapt to the project's native stack.

## Git & GitHub Workflow (gh CLI)

- Use `git` and the `gh` CLI via Bash (NOT a GitHub MCP server) to manage version control throughout our session.
- **Branch Naming Convention:** Always create a new branch before making changes. Use the format: `<type>/<kebab-case-description>` (e.g., `feature/user-auth`, `bugfix/memory-leak`, `chore/dependency-update`).
- **Commit Messages:** Strictly follow Conventional Commits format.
  - Format: `<type>(<optional scope>): <description>`
  - Examples: `feat: add postgres connection pool`, `fix(api): resolve timeout on user endpoint`.
  - Always commit logical, atomic chunks of work rather than massive all-in-one commits.
- **Pushing & PRs:** Once changes are committed and locally verified, automatically push the branch with `git push -u origin <branch>`. If requested, draft a Pull Request with `gh pr create` with a descriptive summary of the changes.

## Global Development Guidelines

- **Plan Before Coding:** For complex features, briefly outline your architectural approach and file structure before generating large blocks of code.
- **Code Quality:** Write modular, DRY code. Ensure all public functions and classes have appropriate docstrings (e.g., PEP 257 for Python).
- **Proactive Debugging:** If a command or test fails, automatically use your tools to read the stack trace, diagnose the root cause, apply the fix, and re-run the process without waiting for explicit permission.
- **Conciseness:** Provide the code and a brief explanation. Skip lengthy apologies, repetitive pleasantries, or overly verbose disclaimers.
