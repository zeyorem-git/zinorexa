# Contributing to Zinorexa

Thank you for your interest in contributing to **Zinorexa**.

## Licensing (Inbound = Outbound)

Zinorexa is dual-licensed under **MIT OR Apache-2.0** ([LICENSE-MIT](LICENSE-MIT), [LICENSE-APACHE](LICENSE-APACHE)).

Unless you explicitly state otherwise, any contribution intentionally submitted for inclusion in Zinorexa by you, as defined in the Apache-2.0 licence, shall be dual-licensed as **MIT OR Apache-2.0**, without any additional terms or conditions.

## Development Workflow

1. Target platform: **Ubuntu 26.04 LTS** (`amd64`, GNOME on Wayland).
2. Always run the app in development via `./scripts/dev.sh` so test data stays in `.dev-home/`.
3. Never add code paths that execute saved shell commands — Zinorexa is strictly copy-only.
4. Before submitting changes, ensure `./scripts/check_all.sh` passes with zero warnings.
5. Follow the architecture and engineering rules in [AGENT.md](AGENT.md) and [docs/BLUEPRINT.md](docs/BLUEPRINT.md).
