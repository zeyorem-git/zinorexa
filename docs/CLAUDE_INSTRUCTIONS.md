# CLAUDE_INSTRUCTIONS.md — Zinorexa live project state

> **Purpose:** this is the hand-off file between the implementation agent and the **Claude Project** (the independent reviewer).
> The implementation agent **updates it at the end of every milestone** (see `AGENT.md` §9).
> The owner **re-uploads it to the Claude Project knowledge** after each milestone, replacing the old copy.
> It never contains secrets, tokens, keys or private paths outside the project.

**Last updated:** 2026-12-07
**Updated by milestone:** M00 — Project initialisation and environment audit

---

## 1. Current position

| Item | Value |
|---|---|
| Current milestone | **M00 — Project initialisation and environment audit** |
| Status | `APPROVED` |
| Last approved milestone | **M00 — Project initialisation and environment audit** |
| Latest git tag | `m00-approved` *(to be pushed in M00 git hand-off)* |
| Next action | Owner runs the M00 git hand-off commands (`remote add`, `commit`, `tag`, `push`) and starts a **new** conversation for **M01** |

## 2. Milestone status

| Milestone | Status | Date | Tag | Report |
|---|---|---|---|---|
| M00 Initialisation | `APPROVED` | 2026-12-07 | `m00-approved` | `docs/milestones/M00_REPORT.md` |
| M01 Foundation | `NOT_STARTED` | — | — | — |
| M02 Commands core | `NOT_STARTED` | — | — | — |
| M03 Seed library and workflows | `NOT_STARTED` | — | — | — |
| M04 Dictionary | `NOT_STARTED` | — | — | — |
| M05 System integration | `NOT_STARTED` | — | — | — |
| M06 Backup and recovery | `NOT_STARTED` | — | — | — |
| M07 Packaging and updates | `NOT_STARTED` | — | — | — |
| M08 Hardening and QA | `NOT_STARTED` | — | — | — |
| M09 Release and GitHub | `NOT_STARTED` | — | — | — |

Status values: `NOT_STARTED` · `IN_PROGRESS` · `AWAITING_REVIEW` · `CHANGES_REQUESTED` · `APPROVED`.

## 3. Project facts (filled in during M00)

| Fact | Value |
|---|---|
| App name | Zinorexa |
| GitHub username | `zeyorem-git` |
| Repository URL | `https://github.com/zeyorem-git/zinorexa.git` (public, HTTPS) |
| Copyright holder (licence files) | Aditya Yadav |
| Maintainer email (package metadata) | `282606742+zeyorem-git@users.noreply.github.com` |
| App identifier | `io.github.zeyorem_git.zinorexa` (recorded in `docs/DECISIONS.md` DEC-001) |
| Licence | `MIT OR Apache-2.0` (`LICENSE-MIT`, `LICENSE-APACHE`) |
| Target platform | Ubuntu 26.04 LTS (`amd64` only) |
| Project root | `~/Documents/Zinorexa` |

## 4. Environment facts (audited in M00)

- **OS:** Ubuntu 26.04.1 LTS (`resolute`), `x86_64` (`amd64`)
- **Session / Desktop:** `XDG_SESSION_TYPE=wayland`, `XDG_CURRENT_DESKTOP=ubuntu:GNOME`, `GNOME Shell 50.1` (`gnome-shell` pkg `50.1-0ubuntu1.5`)
- **Rust toolchain:** `rustc 1.100.0`, `cargo 1.100.0`, `rustup 1.29.3`, `rustfmt 1.11.0-stable`, `clippy 0.1.100`
- **Node / Frontend:** `node v26.13.1`, `npm 12.2.2`
- **C / Build / Packaging:** `git 2.53.0`, `gcc 15.2.0`, `pkg-config 2.5.1`, `patchelf 0.18.0`, `dpkg-dev 1.23.7ubuntu1`, `fakeroot 1.37.2`, `lintian v2.129.0ubuntu2.2`, `desktop-file-utils 0.28`, `polkitd`/`pkexec 127`
- **System libraries (`pkg-config`):** `webkit2gtk-4.1 2.52.6`, `gtk+-3.0 3.24.52`, `ayatana-appindicator3-0.1 0.5.94`, `librsvg-2.0 2.61.3` (`rsvg-convert 2.61.3`), `openssl 3.5.5`
- **GNOME AppIndicator:** `ubuntu-appindicators@ubuntu.com` enabled; legacy `appindicator3-0.1` / `gnome-shell-extension-appindicator` not installed (Ubuntu 26.04 uses Ayatana + `ubuntu-appindicators@ubuntu.com`)
- **Audit / Tauri CLI:** `cargo-audit 0.23.0` (installed via `cargo install`), `cargo-deny 0.21.0`, `tauri-cli 2.12.6`
- **Missing / Deferred:** `apt-utils` (`apt-ftparchive`) not installed — deferred to **M07** by owner decision (`DEC-003`).

## 5. Last milestone summary

Completed **M00 — Project initialisation and environment audit**:
- Audited all required OS, desktop, compiler, library, packaging, and security-audit tools; recorded raw outputs in `docs/milestones/M00_REPORT.md`.
- Installed `cargo-audit 0.23.0` (`cargo install`) and recorded owner-approved `AGENT.md` §2.4 limited exception for RustSec `advisory-db` (`DEC-005`). Deferred `apt-utils` to M07 (`DEC-003`).
- Adopted `io.github.zeyorem_git.zinorexa` as the app identifier (`DEC-001`, runtime portal/D-Bus/Wayland checks deferred to M05) and `amd64`-only target (`DEC-002`).
- Created full Blueprint §6.2 directory scaffold, dual licences (`LICENSE-MIT`, `LICENSE-APACHE`), governance docs (`README.md`, `CONTRIBUTING.md`, `SECURITY.md`, `CHANGELOG.md`, `THIRD_PARTY_NOTICES.md`), `.gitignore` (verified via `git check-ignore`), and `.editorconfig`.
- Built minimal Tauri v2 (`2.13.0`) + Svelte 5 (`5.60.2`) + TypeScript (`5.9.3`) + Vite (`8.4.1`) skeleton with `unwrap_used`/`expect_used`/`panic`/`todo`/`unimplemented`/`dbg_macro` denied in production Rust and allowed in tests.
- Created `scripts/dev.sh` (`.dev-home` sandbox) and `scripts/check_all.sh`; all gates pass (`cargo audit` yank-check timed out, to be re-run in M08). Owner visually confirmed `./scripts/dev.sh` opens the Wayland window cleanly on 2026-12-07. Added `/.tmp/` to `.gitignore` and logged `/tmp` icon-SVG deviation in `DEC-007`.

## 6. Decisions and deviations

See `docs/DECISIONS.md` (`DEC-001` through `DEC-007`):
- `DEC-001`: App identifier `io.github.zeyorem_git.zinorexa` (to be verified at runtime in M05).
- `DEC-002`: Target `amd64` only.
- `DEC-003`: `apt-utils` deferred to M07.
- `DEC-004`: `libayatana-appindicator3-dev` + `ubuntu-appindicators@ubuntu.com` on Ubuntu 26.04.
- `DEC-005`: Limited `AGENT.md` §2.4 exception for `cargo audit` / `cargo deny check` fetching `github.com/rustsec/advisory-db`.
- `DEC-006`: M00 dependency inventory and `Apache-2.0 WITH LLVM-exception` allowance for transitive `target-lexicon` in `src-tauri/deny.toml`.
- `DEC-007`: Deviation from `AGENT.md` §2.1 disclosed for temporary `/tmp/zinorexa_placeholder.svg` during icon generation; future temp files must use gitignored project-local `.tmp/`.
Blueprint amendments: *none*.

## 7. Known issues and open questions

- **`cargo audit` yank check & warning:** An earlier M00 `cargo audit` run hit a crates.io yank-check timeout; on the Revision 1 `./scripts/check_all.sh` re-run, `cargo audit` completed across 406 dependencies with 0 vulnerabilities and 1 informational unmaintained warning on transitive `chrono 0.4.45` (`RUSTSEC-2026-0543`, not in `x86_64-unknown-linux-gnu` dependency graph per `cargo tree`) — **to be re-run in M08**.
- **`scripts/dev.sh` `XDG_CONFIG_HOME` override:** `dev.sh` overrides `XDG_CONFIG_HOME` into `.dev-home/config`; verify theme following in M01 and narrow the override if it hides the user's dconf settings.
- **CSP `'unsafe-inline'` styles:** `src-tauri/tauri.conf.json` currently allows `style-src 'self' 'unsafe-inline'`; tighten in M01.

## 8. Sudo requests log

| # | Milestone | Command (short) | Outcome |
|---|---|---|---|
| — | — | *None in M00 (`apt-utils` deferred to M07)* | — |

## 9. Current file tree (depth ≤ 3)

Generated via `find . -maxdepth 3 -not -path '*/.git*' -not -path '*/node_modules*' -not -path '*/target*' -not -path '*/.dev-home*' | sort` (excluding `dist/`, which is gitignored build output):

- `.editorconfig`, `.gitignore`, `AGENT.md`, `CHANGELOG.md`, `CONTRIBUTING.md`, `LICENSE-APACHE`, `LICENSE-MIT`, `README.md`, `SECURITY.md`, `THIRD_PARTY_NOTICES.md`
- `index.html`, `package.json`, `package-lock.json`, `eslint.config.js`, `svelte.config.js`, `tsconfig.json`, `vite.config.ts`
- `.github/workflows/README.md`, `e2e/README.md`, `packaging/linux/README.md`
- `docs/`: `ARCHITECTURE.md`, `BLUEPRINT.md`, `CLAUDE_INSTRUCTIONS.md`, `DECISIONS.md`, `milestones/M00_REPORT.md`
- `scripts/`: `check_all.sh`, `dev.sh`
- `src/`: `vite-env.d.ts`, `app/{App.svelte,main.ts,routes}`, `lib/{assets,components,features,services,shortcuts,stores,strings,styles,utils}`
- `src-tauri/`: `Cargo.lock`, `Cargo.toml`, `build.rs`, `clippy.toml`, `deny.toml`, `tauri.conf.json`, `capabilities/default.json`, `gen/schemas` (gitignored), `icons/{32x32.png,128x128.png,icon.png}`, `migrations/`, `seeds/`, `tests/`, `src/{lib.rs,main.rs,ipc,services,database,models,system,danger_and_secret_detection}`

## 10. Prerequisites for the next milestone

- Owner reviews revised M00 report, replies `APPROVED M00`, runs the git hand-off (`git remote add origin`, `git add -A`, `git commit`, `git tag m00-approved`, `git push`).

## 11. Review focus for the next review

For **M00**, the reviewer should check:
1. Environment audit is complete and honest with raw command outputs.
2. `DEC-001` (`io.github.zeyorem_git.zinorexa`), `DEC-005` (`advisory-db` exception), and `DEC-007` (`/tmp` deviation + `.tmp/` rule) are accurately documented without speculative claims.
3. No persistent writes outside the project except disclosed tool caches (`~/.cargo`, `~/.rustup`, `~/.npm`).
4. Licence files carry `2026 Aditya Yadav` and standard MIT / Apache-2.0 text.
5. `.gitignore` excludes `target/`, `src-tauri/target/`, `src-tauri/gen/schemas/`, `node_modules/`, `.dev-home/`, `/.tmp/`, `.env*`, keys, Playwright browsers, and `dist/`.
6. `scripts/check_all.sh` passes on the skeleton, with `unwrap`/`expect` denied in production Rust and allowed in tests.
7. Remaining git hand-off commands (`git remote add origin`, first commit, `m00-approved`, push — without `git init`) are accurate.
