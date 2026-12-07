# Zinorexa

**Zinorexa** is an offline-first desktop application for **Ubuntu 26.04 LTS (GNOME on Wayland)** to save, organise, edit, annotate, and copy the Linux commands you use every day, paired with a built-in dictionary of terminal shortcuts and Linux terms.

> **Status:** Early development (Milestone M00 — Project initialisation and environment audit).

## Core Principles

- **Safe by design:** Copy-only. Zinorexa never executes saved commands.
- **Offline first:** Zero telemetry and no remote assets.
- **Permissively licensed:** Dual-licensed under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE).

## Development

Run the sandboxed development shell (stores data under `.dev-home/` inside the repository):

```bash
./scripts/dev.sh
```

Run all quality gates:

```bash
./scripts/check_all.sh
```

## Documentation

- Product specification: [docs/BLUEPRINT.md](docs/BLUEPRINT.md)
- Architecture overview: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- Recorded decisions: [docs/DECISIONS.md](docs/DECISIONS.md)
- Contributing guide: [CONTRIBUTING.md](CONTRIBUTING.md)
- Security policy: [SECURITY.md](SECURITY.md)

## Licence

Dual-licensed under `MIT OR Apache-2.0`. See [LICENSE-MIT](LICENSE-MIT) and [LICENSE-APACHE](LICENSE-APACHE).
