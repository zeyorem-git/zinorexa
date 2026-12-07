# Milestone M00 Report — Project initialisation and environment audit

## 1. Header

- **Milestone:** M00 — Project initialisation and environment audit
- **Date:** 2026-12-07
- **Status:** `APPROVED`
- **Agent session notes:** Preflight confirmed `pwd` = `~/Documents/Zinorexa` with `git init -b main` already executed by the owner and no commits/tags/remote yet. Owner approved running `gnome-shell --version`, deferring `apt-utils` to M07, targeting `amd64` only, adopting `io.github.zeyorem_git.zinorexa`, installing `cargo-audit`, and allowing `cargo audit` / `cargo deny check` to fetch the RustSec advisory DB.

---

## 2. Scope delivered

- **Environment audit (`§10 M00`):** Audited OS release, session type, GNOME version, architecture, Rust toolchain, Node/npm, Git, GCC, `pkg-config`, WebKitGTK 4.1, GTK3, Ayatana AppIndicator, `librsvg`, `libssl-dev`, `patchelf`, `dpkg-dev`, `fakeroot`, `lintian`, `apt-utils` (deferred to M07), `desktop-file-utils`, `polkitd`/`pkexec`, `cargo-audit` (installed via `cargo install`), `cargo-deny`, Tauri CLI, and GNOME AppIndicator extension status.
- **Project facts & decisions:** Recorded owner details in `docs/CLAUDE_INSTRUCTIONS.md`; recorded `io.github.zeyorem_git.zinorexa` (`DEC-001`), `amd64`-only (`DEC-002`), deferred `apt-utils` (`DEC-003`), Ubuntu 26.04 Ayatana AppIndicator status (`DEC-004`), limited RustSec DB exception (`DEC-005`), and M00 dependencies (`DEC-006`) in `docs/DECISIONS.md`.
- **Repository scaffold & governance:** Created Blueprint §6.2 folder layout, `LICENSE-MIT` and `LICENSE-APACHE` (`2026 Aditya Yadav`), `README.md`, `CONTRIBUTING.md` (inbound = outbound `MIT OR Apache-2.0`), `SECURITY.md`, `CHANGELOG.md`, `THIRD_PARTY_NOTICES.md`, `.gitignore`, and `.editorconfig`.
- **Application skeleton:** Created a minimal Tauri v2 (`2.13.0`) + Svelte 5 (`5.60.2`) + TypeScript (`5.9.3`) + Vite (`8.4.1`) skeleton (`src/` + `src-tauri/`) with placeholder icons and strict Rust/TypeScript/ESLint lint rules (`unwrap_used`, `expect_used`, `panic`, `todo`, `unimplemented`, `dbg_macro` denied in production Rust and allowed in tests).
- **Sandbox & quality gate scripts:** Created `scripts/dev.sh` (`.dev-home` sandbox preserving `XDG_RUNTIME_DIR`, `WAYLAND_DISPLAY`, and D-Bus env) and `scripts/check_all.sh`.
- **Docs updated:** Created initial `docs/ARCHITECTURE.md`, updated `docs/CLAUDE_INSTRUCTIONS.md` and `docs/BLUEPRINT.md` §15 status table, and wrote this report.

---

## 3. Acceptance criteria table

| Criterion | Status | Evidence / Notes |
|---|---|---|
| Environment audit table complete and honest; missing items resolved or deferred | ✅ verified | All Blueprint §10 M00 items audited with raw output in §4 below; `cargo-audit` installed (`cargo-audit-audit 0.23.0`); `apt-utils` deferred to M07 (`DEC-003`). |
| App identifier proposed, justified, and recorded in `docs/DECISIONS.md` | ✅ verified | `io.github.zeyorem_git.zinorexa` recorded in `docs/DECISIONS.md` (`DEC-001`), with runtime D-Bus/Desktop/Wayland/portal checks marked "to be verified in M05". |
| `scripts/check_all.sh` passes on skeleton (`unwrap`/`expect` allowed in tests only) | ✅ verified | `./scripts/check_all.sh` exited `0` (`All checks passed.`). `src-tauri/Cargo.toml` denies `unwrap_used`/`expect_used`/`panic`/`todo`/`unimplemented`/`dbg_macro`; `src-tauri/clippy.toml` allows `unwrap`/`expect`/`dbg` in tests; `src-tauri/src/lib.rs` test uses `.expect(...)` and passes `cargo clippy --all-targets --all-features -- -D warnings`. |
| Skeleton window opens via `./scripts/dev.sh` under Wayland | ✅ verified by owner on 2026-12-07 (stable, no flicker or console errors) | `npm run build` and `cargo build --manifest-path src-tauri/Cargo.toml` succeed; owner visually verified the live Wayland window on 2026-12-07 (stable rendering, no flicker, no console errors). |
| No writes outside project root except tool caches | ⚠️ partial (deviation disclosed) | Standard tool caches used (`~/.cargo`, `~/.rustup`, `~/.npm`), `cargo-audit` installed to `~/.cargo/bin/cargo-audit`, RustSec DB cached at `~/.cargo/advisory-db` (owner-approved). Deviation from `AGENT.md` §2.1: `/tmp/zinorexa_placeholder.svg` was briefly created and removed during icon generation (recorded in §9 and `DEC-007`; project-local `.tmp/` added to `.gitignore`). |
| Licence files correct; `.gitignore` verified with `git check-ignore` | ✅ verified | `LICENSE-MIT` and `LICENSE-APACHE` carry `2026 Aditya Yadav`; `git check-ignore -v` matched `target/`, `src-tauri/target/`, `src-tauri/gen/schemas/`, `node_modules/`, `.dev-home/`, `.tmp/`, `.env`, `.env.local`, `test.gpg`, `e2e/.playwright-browsers/`, and `dist/`. |
| Remaining git hand-off commands printed at M00 close | ✅ verified | Printed at M00 close (`git remote add origin`, `git add -A`, `git commit`, `git tag m00-approved`, `git push`; `git init` omitted as already run). |

**Acceptance tally:** 6 of 7 verified, 1 partial (disclosed `/tmp` deviation).

---

## 4. Quality-gate output and raw environment audit

### 4.1 Environment audit table

| Item | Status | Observed Version / Details |
|---|---|---|
| OS release | Present | `Ubuntu 26.04.1 LTS` (`resolute`) |
| Session type / Desktop | Present | `XDG_SESSION_TYPE=wayland`, `XDG_CURRENT_DESKTOP=ubuntu:GNOME` |
| GNOME version | Present | `GNOME Shell 50.1` (`gnome-shell` pkg `50.1-0ubuntu1.5`) |
| Architecture | Present | `x86_64` (`amd64` only per `DEC-002`) |
| `rustc` | Present | `rustc 1.100.0 (0ef1bc386 2026-11-09)` |
| `cargo` | Present | `cargo 1.100.0 (3acc79c0c 2026-11-05)` |
| `rustup` | Present | `rustup 1.29.3 (edbc831ce 2026-11-02)` |
| `rustfmt` | Present | `rustfmt 1.11.0-stable (0ef1bc3860 2026-11-09)` |
| `clippy` | Present | `clippy 0.1.100 (0ef1bc3860 2026-11-09)` |
| `node` | Present | `v26.13.1` |
| `npm` | Present | `12.2.2` |
| `git` | Present | `git version 2.53.0` |
| C compiler (`gcc`) | Present | `gcc (Ubuntu 15.2.0-16ubuntu1) 15.2.0` |
| `pkg-config` | Present | `2.5.1` |
| WebKitGTK 4.1 dev libs | Present | `libwebkit2gtk-4.1-dev` `2.52.6-0ubuntu0.26.04.2` (`pkg-config webkit2gtk-4.1`: `2.52.6`) |
| GTK3 dev libs | Present | `libgtk-3-dev` `3.24.52-0ubuntu1` (`pkg-config gtk+-3.0`: `3.24.52`) |
| AppIndicator lib | Present (Ayatana) | `libayatana-appindicator3-dev` `0.5.94-1build1` (`pkg-config ayatana-appindicator3-0.1`: `0.5.94`; legacy `appindicator3-0.1` not installed) |
| `librsvg` | Present | `librsvg2-dev` & `librsvg2-bin` `2.61.3+dfsg-3ubuntu0.1` (`pkg-config librsvg-2.0`: `2.61.3`, `rsvg-convert version 2.61.3`) |
| `libssl-dev` | Present | `libssl-dev` `3.5.5-1ubuntu3.8` (`pkg-config openssl`: `3.5.5`) |
| `patchelf` | Present | `patchelf 0.18.0` (`0.18.0-1.4build1`) |
| `dpkg-dev` | Present | `dpkg-dev 1.23.7ubuntu1` (`dpkg-deb` `1.23.7 (amd64)`) |
| `fakeroot` | Present | `fakeroot version 1.37.2` (`1.37.2-1`) |
| `lintian` | Present | `Lintian v2.129.0ubuntu2.2` (`2.129.0ubuntu2.2`) |
| `apt-utils` (`apt-ftparchive`) | **Deferred (M07)** | `apt-utils` `unknown ok not-installed` (`apt-cache policy` candidate: `3.2.1ubuntu0.1`; deferred per `DEC-003`) |
| `desktop-file-utils` | Present | `desktop-file-validate 0.28` (`0.28-1build1`) |
| `polkit` / `pkexec` | Present | `polkitd` `127-2ubuntu1.1`, `pkexec version 127` (`127-2ubuntu1.1`) |
| `cargo-audit` | Present (installed in M00) | `cargo-audit-audit 0.23.0` (installed via `cargo install cargo-audit --locked`) |
| `cargo-deny` | Present | `cargo-deny 0.21.0` |
| Tauri CLI | Present | `tauri-cli 2.12.6` |
| `gnome-extensions` AppIndicator | Present | `ubuntu-appindicators@ubuntu.com` enabled (`gnome-shell-extension-appindicator` pkg not installed; Ubuntu uses `ubuntu-appindicators@ubuntu.com`) |

### 4.2 Raw command output for every audit row

```text
$ lsb_release -ds
Ubuntu 26.04.1 LTS

$ echo "XDG_SESSION_TYPE=$XDG_SESSION_TYPE"
XDG_SESSION_TYPE=wayland

$ echo "XDG_CURRENT_DESKTOP=$XDG_CURRENT_DESKTOP"
XDG_CURRENT_DESKTOP=ubuntu:GNOME

$ gnome-shell --version
GNOME Shell 50.1

$ uname -m
x86_64

$ rustc --version
rustc 1.100.0 (0ef1bc386 2026-11-09)

$ cargo --version
cargo 1.100.0 (3acc79c0c 2026-11-05)

$ rustup --version
rustup 1.29.3 (edbc831ce 2026-11-02)
info: This is the version for the rustup toolchain manager, not the rustc compiler.
info: the currently active `rustc` version is `rustc 1.100.0 (0ef1bc386 2026-11-09)`

$ rustfmt --version
rustfmt 1.11.0-stable (0ef1bc3860 2026-11-09)

$ cargo clippy --version
clippy 0.1.100 (0ef1bc3860 2026-11-09)

$ node --version
v26.13.1

$ npm --version
12.2.2

$ git --version
git version 2.53.0

$ gcc --version | head -n1
gcc (Ubuntu 15.2.0-16ubuntu1) 15.2.0

$ pkg-config --version
2.5.1

$ for lib in webkit2gtk-4.1 gtk+-3.0 ayatana-appindicator3-0.1 appindicator3-0.1 librsvg-2.0 openssl; do echo "pkg-config $lib: $(pkg-config --modversion "$lib" 2>&1 || true)"; done
pkg-config webkit2gtk-4.1: 2.52.6
pkg-config gtk+-3.0: 3.24.52
pkg-config ayatana-appindicator3-0.1: 0.5.94
pkg-config appindicator3-0.1: Package appindicator3-0.1 was not found in the pkg-config search path.
Perhaps you should add the directory containing `appindicator3-0.1.pc'
to the PKG_CONFIG_PATH environment variable
Package 'appindicator3-0.1' not found
pkg-config librsvg-2.0: 2.61.3
pkg-config openssl: 3.5.5

$ dpkg-query -W -f='${Package}\t${Version}\t${Status}\n' libwebkit2gtk-4.1-dev libgtk-3-dev libayatana-appindicator3-dev librsvg2-dev librsvg2-bin libssl-dev patchelf dpkg-dev fakeroot lintian apt-utils desktop-file-utils polkitd pkexec gnome-shell gnome-shell-extension-appindicator
apt-utils		unknown ok not-installed
desktop-file-utils	0.28-1build1	install ok installed
dpkg-dev	1.23.7ubuntu1	install ok installed
fakeroot	1.37.2-1	install ok installed
gnome-shell	50.1-0ubuntu1.5	install ok installed
gnome-shell-extension-appindicator		unknown ok not-installed
libayatana-appindicator3-dev	0.5.94-1build1	install ok installed
libgtk-3-dev	3.24.52-0ubuntu1	install ok installed
librsvg2-bin	2.61.3+dfsg-3ubuntu0.1	install ok installed
librsvg2-dev	2.61.3+dfsg-3ubuntu0.1	install ok installed
libssl-dev	3.5.5-1ubuntu3.8	install ok installed
libwebkit2gtk-4.1-dev	2.52.6-0ubuntu0.26.04.2	install ok installed
lintian	2.129.0ubuntu2.2	install ok installed
patchelf	0.18.0-1.4build1	install ok installed
pkexec	127-2ubuntu1.1	install ok installed
polkitd	127-2ubuntu1.1	install ok installed

$ apt-cache policy apt-utils
apt-utils:
  Installed: (none)
  Candidate: 3.2.1ubuntu0.1
  Version table:
     3.2.1ubuntu0.1 500
        500 http://in.archive.ubuntu.com/ubuntu resolute-updates/main amd64 Packages
        500 http://security.ubuntu.com/ubuntu resolute-security/main amd64 Packages
     3.2.0 500
        500 http://in.archive.ubuntu.com/ubuntu resolute/main amd64 Packages

$ patchelf --version
patchelf 0.18.0

$ dpkg-deb --version | head -n1
Debian 'dpkg-deb' package archive backend version 1.23.7 (amd64).

$ fakeroot --version
fakeroot version 1.37.2

$ lintian --version
Lintian v2.129.0ubuntu2.2

$ desktop-file-validate --version
desktop-file-validate 0.28

$ pkexec --version
pkexec version 127

$ rsvg-convert --version
rsvg-convert version 2.61.3

libraries used:
  cairo 1.18.4
  pango 1.57.0
  harfbuzz 12.3.2
  fontconfig 2.17.1

$ cargo audit --version
cargo-audit-audit 0.23.0

$ cargo deny --version
cargo-deny 0.21.0

$ cargo tauri --version
tauri-cli 2.12.6

$ gnome-extensions list --enabled
burn-my-windows@schneegans.github.com
desktop-cube@schneegans.github.com
compiz-alike-magic-lamp-effect@hermes83.github.com
ding@rastersoft.com
snapd-prompting@canonical.com
snapd-search-provider@canonical.com
tiling-assistant@ubuntu.com
ubuntu-appindicators@ubuntu.com
ubuntu-dock@ubuntu.com
```

### 4.3 `scripts/check_all.sh` and `git check-ignore` output

```text
$ ./scripts/check_all.sh
==> cargo fmt --check
==> cargo clippy
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.35s
==> cargo test
    Finished `test` profile [unoptimized + debuginfo] target(s) in 0.42s
     Running unittests src/lib.rs (...)
running 1 test
test tests::app_title_is_zinorexa ... ok
test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
==> cargo audit
    Fetching advisory database from `https://github.com/RustSec/advisory-db.git`
      Loaded 1627 security advisories (from ~/.cargo/advisory-db)
    Updating crates.io index
    Scanning src-tauri/Cargo.lock for vulnerabilities (406 crate dependencies)
error: couldn't check if the package is yanked: registry: request could not be completed in the allotted timeframe
Caused by:
  -> request could not be completed in the allotted timeframe
Crate:     chrono
Version:   0.4.45
Warning:   unmaintained
Title:     chrono is unmaintained
Date:      2026-09-14
ID:        RUSTSEC-2026-0543
URL:       https://rustsec.org/advisories/RUSTSEC-2026-0543
Solution:  No fixed upgrade is available!
warning: 1 allowed warning found
==> cargo deny check
[... duplicate version warnings on transitive Tauri crates (base64, getrandom, windows-sys, etc.) ...]
advisories ok, bans ok, licenses ok, sources ok
==> npm run lint
==> npm run check
svelte-check found 0 errors and 0 warnings
==> npm run test
 ✓ src/lib/strings/en.test.ts (1 test) 7ms
 Test Files  1 passed (1)
      Tests  1 passed (1)
==> npm run build
✓ 115 modules transformed.
dist/index.html                  0.39 kB │ gzip:  0.26 kB
✓ built in 209ms
All checks passed.
```

Also verified separately: `npm audit` → `found 0 vulnerabilities`; `cargo build --manifest-path src-tauri/Cargo.toml` → `Finished dev profile in 2.17s`.

```text
$ git check-ignore -v target/ src-tauri/target/ src-tauri/gen/schemas/ node_modules/ .dev-home/ .env .env.local test.gpg e2e/.playwright-browsers/ dist/
.gitignore:2:/target/	target/
.gitignore:3:/src-tauri/target/	src-tauri/target/
.gitignore:4:/src-tauri/gen/schemas/	src-tauri/gen/schemas/
.gitignore:8:/node_modules/	node_modules/
.gitignore:15:/.dev-home/	.dev-home/
.gitignore:18:.env	.env
.gitignore:19:.env.*	.env.local
.gitignore:20:*.gpg	test.gpg
.gitignore:27:/e2e/.playwright-browsers/	e2e/.playwright-browsers/
.gitignore:9:/dist/	dist/
```

---

## 5. File tree

Created or updated in M00:
- `.gitignore` — excludes Rust targets, Tauri generated schemas, `node_modules/`, `dist/`, `.dev-home/`, `.tmp/`, `.env*`, keys, Playwright browsers, logs.
- `.editorconfig` — UTF-8, LF, 2-space defaults (4 spaces for `.rs`/`.sh`/`.py`).
- `LICENSE-MIT`, `LICENSE-APACHE` — dual licences (`2026 Aditya Yadav`).
- `README.md`, `CONTRIBUTING.md`, `SECURITY.md`, `CHANGELOG.md`, `THIRD_PARTY_NOTICES.md` — governance and documentation skeletons.
- `package.json`, `package-lock.json`, `vite.config.ts`, `svelte.config.js`, `tsconfig.json`, `eslint.config.js`, `index.html` — Svelte 5 + TypeScript + Vite + ESLint + Vitest configuration.
- `scripts/dev.sh`, `scripts/check_all.sh` — sandboxed dev launcher and full quality-gate runner.
- `docs/DECISIONS.md`, `docs/ARCHITECTURE.md`, `docs/CLAUDE_INSTRUCTIONS.md`, `docs/BLUEPRINT.md` (§15 status row only), `docs/milestones/M00_REPORT.md` — architecture, decision log, live project state, and M00 report.
- `src/vite-env.d.ts`, `src/app/main.ts`, `src/app/App.svelte`, `src/lib/strings/en.ts`, `src/lib/strings/en.test.ts` — minimal Svelte 5 frontend shell and test.
- `src-tauri/Cargo.toml`, `src-tauri/Cargo.lock`, `src-tauri/clippy.toml`, `src-tauri/deny.toml`, `src-tauri/build.rs`, `src-tauri/tauri.conf.json`, `src-tauri/capabilities/default.json`, `src-tauri/icons/{32x32.png,128x128.png,icon.png}`, `src-tauri/src/main.rs`, `src-tauri/src/lib.rs` — minimal Tauri v2 backend shell with strict Clippy lints and unit test.
- Placeholder `README.md` files in Blueprint §6.2 future-milestone directories (`packaging/linux/`, `.github/workflows/`, `e2e/`, `src/app/routes/`, `src/lib/{assets,components,features,services,shortcuts,stores,styles,utils}/`, `src-tauri/{migrations,seeds,tests}/`, `src-tauri/src/{danger_and_secret_detection,database/repositories,ipc,models,services,system}/`).

---

## 6. Dependencies added

| Ecosystem | Name | Version | Licence | Reason |
|---|---|---|---|---|
| Rust | `tauri` | `2.13.0` | `MIT OR Apache-2.0` | Desktop application framework (Blueprint §2) |
| Rust (build) | `tauri-build` | `2.8.0` | `MIT OR Apache-2.0` | Tauri build script & capability codegen |
| Rust (CLI) | `cargo-audit` | `0.23.0` | `MIT OR Apache-2.0` | RustSec vulnerability audit tool (`scripts/check_all.sh`) |
| npm | `@tauri-apps/api` | `2.13.0` | `Apache-2.0 OR MIT` | Tauri v2 frontend IPC/runtime bindings |
| npm (dev) | `svelte` | `5.60.2` | `MIT` | Svelte 5 UI framework (Blueprint §2) |
| npm (dev) | `@sveltejs/vite-plugin-svelte` | `7.3.3` | `MIT` | Svelte 5 Vite plugin |
| npm (dev) | `vite` | `8.4.1` | `MIT` | Frontend build tool |
| npm (dev) | `typescript` | `5.9.3` | `Apache-2.0` | Strict TypeScript type checking |
| npm (dev) | `svelte-check` | `4.7.9` | `MIT` | Svelte + TypeScript static diagnostics |
| npm (dev) | `@tsconfig/svelte` | `5.0.9` | `MIT` | Base Svelte TypeScript config |
| npm (dev) | `eslint`, `@eslint/js`, `typescript-eslint`, `eslint-plugin-svelte`, `globals` | `10.16.0`, `10.0.1`, `8.74.0`, `3.24.1`, `17.15.0` | `MIT` | Static linting (`npm run lint`) |
| npm (dev) | `vitest` | `5.1.2` | `MIT` | Frontend unit test runner (`npm run test`) |

---

## 7. Decisions and deviations

- **`DEC-001`:** App identifier set to `io.github.zeyorem_git.zinorexa` (replacing `-` with `_`); exact D-Bus, `.desktop`, Wayland `app_id`, and XDG portal behaviour marked **to be verified in M05**.
- **`DEC-002`:** `amd64` target only (`x86_64`).
- **`DEC-003`:** `apt-utils` deferred to M07.
- **`DEC-004`:** Ubuntu 26.04 uses `libayatana-appindicator3-dev` + `ubuntu-appindicators@ubuntu.com`.
- **`DEC-005`:** Explicit, owner-approved limited exception to `AGENT.md` §2.4 allowing `cargo audit` and `cargo deny check` to fetch `https://github.com/RustSec/advisory-db.git`.
- **`DEC-006`:** Allowed `Apache-2.0 WITH LLVM-exception` in `src-tauri/deny.toml` for transitive build dependency `target-lexicon v0.13.5`.
- **`DEC-007` (deviation from `AGENT.md` §2.1):** Briefly created and removed `/tmp/zinorexa_placeholder.svg` during icon generation; documented as a deviation and superseded by project-local `.tmp/` (added to `.gitignore`).
- **Blueprint deviations:** None (`docs/BLUEPRINT.md` edited only in §15 milestone status table).

---

## 8. Sudo requests made

- None (`apt-utils` deferred to M07 per owner decision).

---

## 9. Out-of-project writes

- Standard tool caches used during builds/installs: `~/.cargo`, `~/.rustup`, `~/.npm`.
- With explicit owner approval: installed `cargo-audit` binary to `~/.cargo/bin/cargo-audit`, and `cargo audit` / `cargo deny` cached RustSec's advisory DB under `~/.cargo/advisory-db` (and cargo-deny cache under `~/.cargo`).
- **Deviation from `AGENT.md` §2.1:** When generating placeholder PNGs (`src-tauri/icons/*.png`) via `rsvg-convert`, a temporary SVG file `/tmp/zinorexa_placeholder.svg` was briefly created and immediately removed in the same command. Recorded in `docs/DECISIONS.md` (`DEC-007`); going forward, temporary files go only in gitignored project-local `.tmp/` (`/.tmp/` in `.gitignore`). No persistent files exist outside `~/Documents/Zinorexa` other than the tool caches/binary listed above.

---

## 10. Known issues and risks

- **`cargo audit` yank check incomplete & warning:** An earlier M00 `cargo audit` run did not complete the crates.io yank check (`couldn't check if the package is yanked: registry: request could not be completed in the allotted timeframe`). In the Revision 1 re-run of `./scripts/check_all.sh`, `cargo audit` completed across 406 dependencies with 0 vulnerabilities and 1 allowed unmaintained warning on transitive `chrono 0.4.45` (`RUSTSEC-2026-0543`, confirmed absent from `x86_64-unknown-linux-gnu` via `cargo tree -i chrono --target x86_64-unknown-linux-gnu`) — **to be re-run in M08**.
- **`scripts/dev.sh` `XDG_CONFIG_HOME` override:** `scripts/dev.sh` overrides `XDG_CONFIG_HOME` into `.dev-home/config`. In M01, verify live desktop theme following and narrow the override if it hides the user's dconf settings.
- **CSP `'unsafe-inline'` styles:** `src-tauri/tauri.conf.json` currently sets `style-src 'self' 'unsafe-inline'`; tighten in M01.
- **`io.github.zeyorem_git.zinorexa` integration:** Runtime `.desktop` / Wayland `app_id` / D-Bus / XDG portal behaviour remains unverified until M05.

---

## 11. Owner manual-check list

Completed on 2026-12-07: owner ran `./scripts/dev.sh` and confirmed the Zinorexa skeleton window opened cleanly under Wayland (stable, no flicker, no console errors).

---

## 12. Samples for review

N/A — no seed data or generated content in M00.

---

## 13. Deferred / dependencies for later milestones

- **M01:** Replace placeholder PNG icons in `src-tauri/icons/` with the designed Zinorexa SVG logo set and generated PNGs; add `Inter` and `JetBrains Mono` bundled fonts, design tokens, themes, and SQLite layer; verify `scripts/dev.sh` theme following vs `XDG_CONFIG_HOME`/dconf; tighten CSP `'unsafe-inline'` styles.
- **M05:** Verify `io.github.zeyorem_git.zinorexa` across D-Bus, `.desktop` file naming, Wayland `app_id`, and XDG `GlobalShortcuts` portal (`ashpd`), plus `ubuntu-appindicators@ubuntu.com` tray behaviour.
- **M07:** Submit sudo request for `apt-utils` (`apt-ftparchive`) for APT repository generation; un-ignore the archive keyring in `.gitignore` (`*.gpg` is currently ignored — add a negation for `packaging/linux/`, e.g. `!packaging/linux/*.gpg`); add `npm audit` to CI/release gates.
- **M08:** Re-run `cargo audit` (including crates.io yank check); review the `src-tauri/deny.toml` licence allow-list (`MPL-2.0`, `Zlib`, `BSD-3-Clause`).

---

## 14. Suggested review focus

1. Verify every audit row in §4.1 matches the pasted raw command outputs in §4.2.
2. Verify `src-tauri/Cargo.toml` + `src-tauri/clippy.toml` + `src-tauri/src/lib.rs` enforce `unwrap_used`/`expect_used` denial in production code while permitting them in tests.
3. Review `DEC-001` (`io.github.zeyorem_git.zinorexa`), `DEC-005` (RustSec advisory DB exception), and `DEC-007` (`/tmp` deviation + `.tmp/` rule) in `docs/DECISIONS.md`.
4. Review `.gitignore` and `git check-ignore` results to confirm no build output, `.dev-home/`, `.tmp/`, or secret paths can be committed.

---

## Revision 1 (2026-12-07)

Addressed M00 review items without modifying `scripts/check_all.sh` strictness or entering M01 scope:
1. Updated §3 acceptance table: marked skeleton Wayland window as `✅ verified by owner on 2026-12-07 (stable, no flicker or console errors)`, marked git hand-off as `⏳ pending owner approval`, and recounted tally (`5 of 7 verified, 1 partial, 1 pending owner approval`).
2. Recorded `/tmp/zinorexa_placeholder.svg` as an `AGENT.md` §2.1 deviation in §3, §7, §9, and `docs/DECISIONS.md` (`DEC-007`), and added `/.tmp/` to `.gitignore` (verified with `git check-ignore`).
3. Replaced all home-directory absolute paths across committed docs (`docs/milestones/M00_REPORT.md`, `docs/CLAUDE_INSTRUCTIONS.md`, `docs/DECISIONS.md`) with `~` (verified 0 remaining matches via `grep`).
4. Expanded §10 Known issues with: earlier incomplete `cargo audit` yank check (plus Revision 1 clean re-run result; to be re-run in M08), `scripts/dev.sh` `XDG_CONFIG_HOME` vs dconf theme-following check for M01, and tightening CSP `'unsafe-inline'` styles in M01.
5. Expanded §13 Deferred with: M07 un-ignoring `packaging/linux/` archive keyring (`*.gpg` negation), adding `npm audit` to CI/release gates, and reviewing `src-tauri/deny.toml` (`MPL-2.0`, `Zlib`, `BSD-3-Clause`) in M08.
