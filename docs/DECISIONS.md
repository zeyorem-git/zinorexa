# Architecture and Engineering Decisions

This document records non-obvious technical decisions, Blueprint clarifications, environment findings, and dependency justifications for **Zinorexa**.

---

## DEC-001 — Application Identifier (`io.github.zeyorem_git.zinorexa`)
- **Date:** 2026-12-07 (Milestone M00)
- **Status:** Approved by owner
- **Decision:** Use **`io.github.zeyorem_git.zinorexa`** as the application identifier (replacing the hyphen in GitHub username `zeyorem-git` with an underscore `_`).
- **Rationale:**
  - Preliminary specification checks suggest that while D-Bus well-known bus names, `.desktop` file names, GLib `g_application_id_is_valid()`, and `ashpd`/`xdg-desktop-portal` syntax rules allow hyphens, hyphens are discouraged because D-Bus object paths and interface names forbid hyphens and require `_` escaping.
  - Using `_` instead of `-` avoids potential escaping mismatches between the `.desktop` file basename, Wayland `app_id`, D-Bus bus/object paths, and XDG desktop portal registration.
  - **To be verified in M05:** Exact runtime compliance across D-Bus activation, `.desktop` file naming, Wayland `app_id` window grouping on GNOME Shell 50.1, XDG `GlobalShortcuts` portal (`ashpd`), and Tauri v2's `tauri.conf.json` GTK app-ID behaviour (`enableGTKAppId` or equivalent configuration in the installed Tauri v2 release) will be verified directly in Milestone M05 when system integration is implemented.
- **Alternatives considered:** `io.github.zeyorem-git.zinorexa` (rejected to avoid hyphen-escaping risks across D-Bus and portal layers).

---

## DEC-002 — Target Architecture (`amd64` only)
- **Date:** 2026-12-07 (Milestone M00)
- **Status:** Approved by owner
- **Decision:** Build and package for **`amd64` (`x86_64`) only**.
- **Rationale:** `uname -m` on the owner's Ubuntu 26.04.1 LTS machine returned `x86_64`. Per `docs/BLUEPRINT.md` §2, `arm64` is only added if M00 finds the owner's machine needs it.

---

## DEC-003 — Deferred `apt-utils` (`apt-ftparchive`) to Milestone M07
- **Date:** 2026-12-07 (Milestone M00)
- **Status:** Approved by owner
- **Decision:** Defer installing `apt-utils` (`apt-ftparchive`) until Milestone M07 (Packaging and updates).
- **Rationale:** `apt-ftparchive` is only required when generating the APT repository metadata in M07 (`scripts/make_apt_repository.sh`). Deferring it keeps M00 free of `sudo` requests.

---

## DEC-004 — AppIndicator Library & GNOME Extension on Ubuntu 26.04
- **Date:** 2026-12-07 (Milestone M00)
- **Status:** Observed in M00 audit (runtime tray verification deferred to M05)
- **Decision:** Target `libayatana-appindicator3-dev` (`ayatana-appindicator3-0.1` 0.5.94) and rely on Ubuntu's built-in `ubuntu-appindicators@ubuntu.com` GNOME Shell extension.
- **Rationale:** Ubuntu 26.04 LTS does not ship legacy `appindicator3-0.1` or the separate Debian `gnome-shell-extension-appindicator` package by default; `ayatana-appindicator3-0.1` is installed and `ubuntu-appindicators@ubuntu.com` is already enabled in GNOME Shell 50.1.

---

## DEC-005 — Limited `AGENT.md` §2.4 Exception for RustSec Advisory Database
- **Date:** 2026-12-07 (Milestone M00)
- **Status:** Approved by owner
- **Decision:** Grant an explicit, limited exception to `AGENT.md` §2.4 solely for `cargo audit` and `cargo deny check` to fetch the RustSec advisory database (`github.com/rustsec/advisory-db`) into the Cargo cache.
- **Rationale:** Both security gates required by `AGENT.md` §5.3 and `docs/BLUEPRINT.md` §6.7 (`scripts/check_all.sh`) read the RustSec advisory database hosted on GitHub. All other development network access remains strictly limited to `crates.io` and the npm registry.

---

## DEC-006 — M00 Dependencies
- **Date:** 2026-12-07 (Milestone M00)
- **Status:** Recorded

| Ecosystem | Package | Lockfile Version | Licence | Purpose | Alternatives Considered |
|---|---|---|---|---|---|
| Rust (runtime) | `tauri` | `2.13.0` | `MIT OR Apache-2.0` | Desktop application shell and WebView runtime | Fixed by Blueprint §2 (no other GUI framework considered) |
| Rust (build) | `tauri-build` | `2.8.0` | `MIT OR Apache-2.0` | Tauri v2 build-time codegen and capability schemas | Required by Tauri v2 |
| Rust (CLI tool) | `cargo-audit` | `0.23.0` | `MIT OR Apache-2.0` | Vulnerability scanning against RustSec DB (`scripts/check_all.sh`) | Required by Blueprint §10 M00 |
| npm (runtime) | `@tauri-apps/api` | `2.13.0` | `Apache-2.0 OR MIT` | Official Tauri v2 frontend JS/TS bindings | Required for Tauri v2 IPC |
| npm (dev) | `svelte` | `5.60.2` | `MIT` | Svelte 5 UI framework | Fixed by Blueprint §2 |
| npm (dev) | `@sveltejs/vite-plugin-svelte` | `7.3.3` | `MIT` | Vite integration for Svelte 5 | Official Svelte Vite plugin |
| npm (dev) | `vite` | `8.4.1` | `MIT` | Frontend bundler and dev server | Fixed by Blueprint §2 |
| npm (dev) | `typescript` | `5.9.3` | `Apache-2.0` | Strict TypeScript type checking (`<6.1.0` for `svelte-check`/`typescript-eslint` peer compatibility) | Fixed by Blueprint §2 |
| npm (dev) | `svelte-check` | `4.7.9` | `MIT` | Svelte template and TypeScript static checker (`npm run check`) | Official Svelte type-checker |
| npm (dev) | `@tsconfig/svelte` | `5.0.9` | `MIT` | Base Svelte TypeScript compiler settings | Official Svelte tsconfig preset |
| npm (dev) | `eslint`, `@eslint/js`, `typescript-eslint`, `eslint-plugin-svelte`, `globals` | `10.16.0`, `10.0.1`, `8.74.0`, `3.24.1`, `17.15.0` | `MIT` | JS/TS/Svelte static linting (`npm run lint`) | Standard ESLint flat-config stack |
| npm (dev) | `vitest` | `5.1.2` | `MIT` | Frontend unit test runner (`npm run test`) | Jest (heavier ESM setup with Vite) |

Note: Transitive Cargo dependency `target-lexicon v0.13.5` (pulled in as a build dependency by `system-deps` for `gtk`/`webkit2gtk`) carries `Apache-2.0 WITH LLVM-exception`, which is explicitly allowed in `src-tauri/deny.toml` as an OSI-approved permissive licence compatible with `MIT OR Apache-2.0`.

---

## DEC-007 — Project-Local `.tmp/` Rule Following M00 `/tmp` Deviation
- **Date:** 2026-12-07 (Milestone M00 Revision 1)
- **Status:** Recorded (deviation from `AGENT.md` §2.1)
- **Context:** During M00 placeholder icon generation (`src-tauri/icons/*.png` via `rsvg-convert`), `/tmp/zinorexa_placeholder.svg` was briefly created and immediately deleted in the same command. Writing outside `~/Documents/Zinorexa` to `/tmp` violated `AGENT.md` §2.1.
- **Decision:** Any future temporary files created by build/helper commands must be placed in a gitignored project-local `.tmp/` directory (`/.tmp/` in `.gitignore`) rather than `/tmp`.
