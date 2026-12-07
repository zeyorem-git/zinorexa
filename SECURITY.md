# Security Policy

## Supported Scope

Zinorexa targets **Ubuntu 26.04 LTS (`amd64`)** and is currently in early development (pre-1.0).

## Security Design

- Zinorexa is **offline-first** with zero telemetry.
- Zinorexa is **copy-only** and never executes saved commands.
- Production builds enforce a strict Content Security Policy with no remote scripts or fonts.
- All third-party dependencies are audited with `cargo audit`, `cargo deny`, and `npm audit`.

## Reporting a Vulnerability

Please **do not** open a public GitHub issue for security vulnerabilities.

Instead, report potential security issues privately to the maintainer:
- Email: `282606742+zeyorem-git@users.noreply.github.com` (or use GitHub Private Vulnerability Reporting on `https://github.com/zeyorem-git/zinorexa` once enabled).

Please include steps to reproduce, affected version/commit, and potential impact. You should receive an acknowledgement within 72 hours.
