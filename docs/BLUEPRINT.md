# Zinorexa — Blueprint

**Version:** 1.0 · **Target OS:** Ubuntu 26.04 LTS (Debian-based only) · **Session:** GNOME on Wayland
**Status of this file:** Source of truth. Changes only by owner amendment (see §14).

---

## 1. Vision and principles

**Zinorexa** is an offline desktop app to **save, organise, edit, annotate and copy the Linux commands you use every day**, with a built-in dictionary of terminal shortcuts and Linux terms.

Principles, in priority order:

1. **Safe by design.** The app never executes saved commands. Data is never lost silently. Everything destructive is reversible or backed up.
2. **Offline first.** No telemetry, no remote assets. The only network feature is a user-visible update check.
3. **Fast and calm.** Instant search, instant copy, minimal clutter. Keyboard-first, mouse-friendly.
4. **Beautiful and minimal.** Premium feel, restrained palette, excellent typography, light and dark themes.
5. **Open and welcoming.** Permissively licensed so any Debian/Ubuntu user can install, use, adapt and redistribute it.
6. **Readable code.** A newcomer can understand the codebase from folder and file names alone.

---

## 2. Fixed decisions

| Topic | Decision |
|---|---|
| App name / package / binary | `Zinorexa` / `zinorexa` / `zinorexa` |
| App identifier | `io.github.<GITHUB_USERNAME>.zinorexa` (confirmed in M00) |
| GUI framework | **Tauri v2** (Rust backend, WebView frontend) |
| Frontend | **Svelte 5 + TypeScript + Vite**, plain CSS with design tokens. No Tailwind, no UI kit |
| Icons | Lucide icon set (ISC licence), self-bundled |
| Storage | **SQLite** via `rusqlite` (bundled), WAL mode, FTS5 search, forward-only migrations |
| Fonts (bundled, offline) | **Inter** (UI), **JetBrains Mono** (commands). Both SIL OFL 1.1, via `@fontsource` npm packages |
| Platforms | Ubuntu 26.04 LTS, amd64 (arm64 only if M00 finds the owner's machine needs it). No other distro |
| Display server | Wayland (GNOME 50). No X11 code paths |
| Distribution | `.deb` packages in a **signed APT repository** on GitHub Pages, plus `.deb` files on GitHub Releases. **No AppImage, no Flatpak, no Snap** |
| Updates | Two front doors, one owner (see §8): `sudo apt update && sudo apt upgrade`, and in-app update that triggers the same apt upgrade through polkit |
| Repository | **Public** GitHub repo `zinorexa`, HTTPS. Owner runs all write git commands |
| Licence | **`MIT OR Apache-2.0`** (dual). Files: `LICENSE-MIT`, `LICENSE-APACHE` |
| Language of UI | English only (strings centralised for future translation) |
| Commands run by app | **Never.** Copy-only |

**Why this licence:** permissive, no restrictions on installing, using, modifying or redistributing; Apache-2.0 adds an explicit patent grant; offering both is the Rust ecosystem convention and keeps the project compatible with the widest range of downstream use.

---

## 3. Audience

Owner first. But any Ubuntu/Debian user must be able to adopt it in their own way: everything is editable and deletable, built-in content is removable, data is exportable as plain JSON, and nothing is tied to the owner's machine or account.

---

## 4. Functional specification

### 4.1 Organisation model (two axes, no duplicates)

Each saved command has **one Category**, **one Type**, any number of **Tags**, and independent **flags**.

**Categories** (built-in, all editable/deletable, user can add more):
Git · Search & Text (grep, sed, awk, find) · Files & Directories · System Information · Processes & Services (systemd) · Package Management (apt, dpkg, snap) · Networking · Bluetooth & Wi-Fi · Disk & Storage · Users & Permissions · Archives & Compression · Rust & Cargo · Developer Tools (Node, Python, Docker) · Daily Workflows

**Types** (fixed set, shown as badges and filters):
| Type | Meaning |
|---|---|
| One-liner | A single command |
| Multi-step workflow | Several ordered lines, each copyable, plus "Copy all" |
| Version check | A command that prints a tool/app version |
| Installation | Installs software (usually with sudo) |
| Template | Contains `{{placeholders}}` the user fills at copy time |

**Flags** (independent of category/type):
- `requires_sudo` — auto-detected (`sudo`, `pkexec`) and manually overridable
- `is_dangerous` — auto-detected from a pattern list (`rm -rf`, `dd of=`, `mkfs`, `wipefs`, `shred`, `chmod -R 777`, `git push --force`, `git reset --hard`, fork-bomb patterns…), manually overridable
- `is_favourite`

**Smart views** (virtual, computed from flags/types, so "all sudo commands" live in one place without duplicating anything):
All · Favourites · Recent · **Sudo** · **Dangerous** · **Version Checks** · **Installs** · Trash.

### 4.2 Creating, editing and annotating commands
- Fields: title, command body (multi-line, monospaced), description, category, type, tags, flags, **note**, **flag explanations**.
- **Note:** free text (light formatting) for personal reference.
- **Flag explanations:** a table of `token → explanation` (for example `-r → recurse into directories`). Clicking a token in the command body pre-fills a new row. Shown beside the command, searchable, copyable as a block.
- Full edit of **everything**, including built-in items. Editing a built-in marks it `user_modified` so later seed updates never overwrite it.
- Duplicate, move category, bulk select (move, tag, delete, export).
- **Placeholders:** `{{name}}` or `{{name|default}}`. On copy, a small dialog asks for values (Tab moves between fields, Enter confirms).
- **Warnings (non-blocking):** likely secret detected (tokens, `password=`, private-key headers) on save; danger confirmation on copy of a dangerous command (default focus on **Cancel**).

### 4.3 Copy UX
- One-click **Copy** button on every command, every step, every version check; keyboard `Enter` on the selected row copies it.
- Visual feedback: button morphs to a check mark, subtle toast "Copied", optional soft sound **off by default**.
- Multi-step workflows: copy a single step, copy all joined with newlines, or copy as a shell script with a shebang.
- Copy never adds hidden characters or trailing whitespace; copies exactly what is displayed after placeholder substitution.
- Copy count and last-used timestamps feed "Recent".

### 4.4 Version-check system
A dedicated view groups **version-check** commands by category/tool (Rust, Cargo, Git, Node, Python, Docker, GCC, system tools…).
- Per group and for the whole view: **Copy all** (joined with newlines) to paste one block that prints every version.
- Users can add their own tool checks like any command.
- Seed examples: `rustc --version`, `cargo --version`, `rustup --version`, `git --version`, `node --version`, `npm --version`, `python3 --version`, `gcc --version`, `lsb_release -ds`, `uname -r`, `systemctl --version | head -n1`.

### 4.5 Workflows and checklists ("mark complete")
- **Checklists** are ordered lists of steps; a step may link to a saved command (copy button inline) or be plain text.
- Built-in examples: "Start of day", "Update and clean system", "New Rust project", "Fresh Git repo", "Bluetooth troubleshooting".
- Each step can be marked complete with `Space` or `Enter`; progress bar per checklist; **Reset** starts a fresh run; optional auto-reset daily (setting).
- Checklists are fully editable (add, reorder, delete steps) and soft-deletable.

### 4.6 Dictionary
- **Kinds:** `shortcut` (terminal/shell shortcuts such as `Ctrl+R`, `Ctrl+A`, `!!`, `Alt+.`) and `term` (Linux concepts).
- Pre-seeded: **at least 300 entries** (≥ 50 shortcuts, ≥ 250 terms). Accuracy rules in §11.
- Each entry: term, kind, category, short meaning (1–3 sentences), optional example, see-also links, source hint (for example `man 7 signal`).
- Add, edit, delete (soft), restore. Built-in entries are marked and fully editable. Search, filter by kind/category, A–Z jump.

### 4.7 Search
- Global search (`Ctrl+K` or `/`) across commands, notes, flag explanations, tags, checklists and dictionary, results grouped by type.
- SQLite FTS5 (trigram tokenizer for substring matching) ranked by relevance with recents/favourites boost. Must feel instant (target < 50 ms for 5,000 entries).
- Filters by category, type, flags.

### 4.8 Trash
- All deletes are soft. Trash view shows deleted commands, checklists and dictionary entries with **Restore** and **Delete forever**. Auto-purge after N days (default 30, configurable, can be disabled). An **Undo** toast appears right after any delete (`Ctrl+Z`).

### 4.9 Settings
Appearance (Light / Dark / **System**, UI scale 90–125 %), behaviour (close to tray, start at login, start hidden, auto-reset checklists, soft sound), shortcuts (view; global shortcut re-bind helper), data (backup now, restore, export/import, open data folder, restore default content), updates (current version, check now, automatic daily check on/off, release notes), about (version, licence, logo, links).
Settings save with `Enter` in single-line fields and instantly for toggles.

### 4.10 Keyboard map (in-app)

| Keys | Action |
|---|---|
| `Ctrl+N` | New command |
| `Ctrl+K` or `/` | Focus global search / palette |
| `Ctrl+,` | Settings |
| `Alt+1…6` | Switch section (Commands, Version Checks, Workflows, Dictionary, Trash, Settings) |
| `↑ ↓` or `J K` | Move selection |
| `Enter` | Copy selected command (list) · save (single-line forms) · mark step complete (checklist) · confirm dialog |
| `Ctrl+Enter` | Save in multi-line editors |
| `Ctrl+S` | Save current editor |
| `E` | Edit selected |
| `F` | Toggle favourite |
| `Ctrl+D` | Duplicate |
| `Delete` | Move to trash (with Undo) |
| `Ctrl+Z` | Undo last delete |
| `Space` | Toggle checklist step |
| `Esc` | Close / cancel / back |
| `?` or `F1` | Shortcut cheat sheet |
| **`Ctrl+Alt+Z`** (system-wide) | Show/hide Zinorexa from anywhere |

Rules: no shortcut may clash with WebView or GNOME defaults; typing in a field never triggers a single-letter shortcut; the cheat sheet is generated from one shortcut registry so docs never drift.

### 4.11 Tray and global shortcut
- Once launched, the app lives in the **system tray**. Menu: *Open Zinorexa*, *Hide*, *Quit* (all actions available from the menu, because tray clicks are unreliable on Linux).
- Closing the window **hides to tray** (default on; first time shows a toast explaining how to quit).
- **Single instance:** launching again focuses the running window; `zinorexa --toggle` toggles visibility.
- **Global shortcut `Ctrl+Alt+Z`** via the XDG GlobalShortcuts portal; clear message in Settings if the desktop refuses it, with the `--toggle` fallback and exact steps to bind it in GNOME Settings.
- Autostart at login (optional, off by default) through a `.desktop` entry located by the app's path resolver (so the dev sandbox never touches the real autostart folder).

---

## 5. Design system

### 5.1 Look and feel
Quiet, premium, minimal. Zinc-based neutrals, one refined accent, generous spacing, subtle depth (soft borders and shadows, no heavy gradients), smooth short transitions (120–180 ms), no skeuomorphism.

Starter tokens (agent proposes final values in M01 for approval):
- Neutrals: zinc scale. Dark background ≈ `#0B0B0E`, surface `#131318`, border `#26262E`; light background ≈ `#FAFAFA`, surface `#FFFFFF`, border `#E7E7EC`.
- Accent: a calm teal/emerald (≈ `#14B8A6` family) used sparingly: focus ring, primary button, selection.
- Semantic: success green, warning amber, danger red — always paired with an icon or text, never colour alone.
- Radii 8/12 px; spacing scale 4-px base; type scale 12/13/14/16/20/28.

### 5.2 Themes
Exactly three options: **Light**, **Dark**, **System** (follows the desktop live). No other themes. No flash of the wrong theme at startup. Both themes meet WCAG AA contrast.

### 5.3 Typography and logo
- Inter for UI, JetBrains Mono for commands, both bundled as woff2. No external requests.
- **Logo:** a new, original SVG created in M01. Geometric and minimal, based on a "Z" and a terminal prompt motif, one or two colours. Deliver: `logo.svg` (full), `logo-mark.svg`, `logo-mono.svg` (single colour for tray/symbolic use), generated PNG sizes (16–512 px) for the `.deb` and tray, readable at 16 px.

### 5.4 Resolution and scaling matrix (must pass in every UI milestone)
The UI uses relative units (`rem`, `%`, `clamp()`, CSS grid/flex, container queries), vector assets only, and caps line length on ultra-wide windows.

| Class | Physical | Scale factors to check |
|---|---|---|
| HD | 1280×720 and 1366×768 | 100 % |
| FHD | 1920×1080 | 100 %, 125 %, 150 % |
| QHD | 2560×1440 | 100 %, 125 %, 150 %, 200 % |
| 4K | 3840×2160 | 150 %, 200 %, 300 % |
| Ultra-wide | 3440×1440 | 100 %, 125 % |

- Minimum logical window size **960×600**. Below the master-detail breakpoint, panes stack. No clipped text, horizontal scroll, overlapping elements or blurry icons at any combination.
- Layout: collapsible sidebar (icons + labels), top search bar, list pane + detail pane on wide windows, single pane when narrow.
- The window remembers size (Wayland does not allow restoring position).
- Verification: Playwright screenshots at the matrix viewports against the frontend with mocked IPC, plus the owner's manual check on the real window.

### 5.5 Accessibility
Keyboard-complete, visible focus rings, ARIA roles and labels, `prefers-reduced-motion` respected, text scales with the UI scale setting, no information conveyed by colour alone.

---

## 6. Architecture

### 6.1 Layers
`Svelte UI` → `services/ipc.ts` → **Tauri IPC handlers** (thin) → **services** (business rules) → **repositories** (SQL) → **SQLite**.
Cross-cutting: error type, logging, path resolver, seed engine, backup service, update checker.

### 6.2 Project layout (human-readable names)

```
Zinorexa/
├── AGENT.md
├── README.md
├── LICENSE-MIT
├── LICENSE-APACHE
├── THIRD_PARTY_NOTICES.md
├── CHANGELOG.md
├── CONTRIBUTING.md
├── SECURITY.md
├── .gitignore  .editorconfig
├── package.json  package-lock.json  vite.config.ts  svelte.config.js  tsconfig.json
├── docs/
│   ├── BLUEPRINT.md  CLAUDE_INSTRUCTIONS.md  ARCHITECTURE.md  DECISIONS.md
│   ├── DESIGN_SYSTEM.md  KEYBOARD_SHORTCUTS.md  UPDATE_SYSTEM.md
│   ├── RELEASE_GUIDE.md  QA_CHECKLIST.md
│   └── milestones/            (M00_REPORT.md … M09_REPORT.md)
├── scripts/
│   ├── dev.sh  check_all.sh  build_release.sh  make_apt_repository.sh
├── packaging/linux/           (desktop file, metainfo, polkit policy, update helper,
│                               apt source file, archive keyring, debian copyright)
├── .github/workflows/         (ci.yml, release.yml)
├── e2e/                       (Playwright viewport + keyboard tests)
├── src/                       (frontend)
│   ├── app/                   (App.svelte, main.ts, routes)
│   └── lib/
│       ├── components/        (button, dialog, toast, badge, input, …)
│       ├── features/          (commands, version-checks, workflows, dictionary,
│       │                       trash, settings, updates, search)
│       ├── services/          (ipc.ts — the only place that calls the backend)
│       ├── stores/  strings/  shortcuts/  utils/
│       ├── styles/            (tokens.css, themes.css, base.css)
│       └── assets/            (fonts, logo)
└── src-tauri/
    ├── Cargo.toml  tauri.conf.json  build.rs
    ├── capabilities/  icons/
    ├── migrations/            (0001_initial.sql, …)
    ├── seeds/                 (commands.v1.json, dictionary.v1.json, checklists.v1.json)
    ├── tests/                 (integration tests)
    └── src/
        ├── main.rs  lib.rs  error.rs  app_paths.rs  logging.rs
        ├── ipc/               (thin Tauri command handlers)
        ├── services/          (saved_command_service, dictionary_service,
        │                       checklist_service, search_service, settings_service,
        │                       backup_service, update_service, seed_service)
        ├── database/          (connection.rs, migrations.rs, repositories/)
        ├── models/
        ├── system/            (tray.rs, global_shortcut.rs, single_instance.rs,
        │                       autostart.rs, notifications.rs)
        └── danger_and_secret_detection/
```

*Naming note:* saved shell commands are called **saved commands** in code (`SavedCommand`, `saved_commands`) so they are never confused with Tauri's own "commands" (called **IPC handlers**).

### 6.3 Data model (SQLite)
IDs are ULIDs (text). Timestamps are UTC ISO-8601. Soft delete via `deleted_at`.

- `categories(id, name, slug, icon, sort_order, is_builtin, seed_key, user_modified, created_at, updated_at, deleted_at)`
- `saved_commands(id, title, body, description, category_id, command_type, requires_sudo, is_dangerous, is_favourite, note, use_count, last_used_at, is_builtin, seed_key, seed_version, user_modified, created_at, updated_at, deleted_at)`
- `flag_explanations(id, saved_command_id, token, explanation, position)`
- `tags(id, name)` · `saved_command_tags(saved_command_id, tag_id)`
- `checklists(id, title, description, is_builtin, seed_key, user_modified, created_at, updated_at, deleted_at)`
- `checklist_items(id, checklist_id, position, label, saved_command_id NULL, note)`
- `checklist_runs(id, checklist_id, started_at, completed_at)` · `checklist_run_items(run_id, item_id, completed_at)`
- `dictionary_terms(id, term, kind, category, meaning, example, source_hint, is_builtin, seed_key, seed_version, user_modified, created_at, updated_at, deleted_at)` · `dictionary_links(term_id, related_term_id)`
- `settings(key, value)` · `seed_state(seed_name, applied_version, applied_at)` · `schema_migrations(version, applied_at)`
- FTS5 virtual tables for saved commands (title, body, description, note, tags, flag text) and dictionary terms, kept in sync by triggers.

### 6.4 Seed engine
Seeds are versioned JSON embedded in the binary. Applying is **idempotent** by `seed_key`:
- new seed entry → inserted;
- existing, unmodified → updated to the newer seed version;
- `user_modified = 1` → never overwritten;
- user-deleted built-in → stays deleted (in trash) unless the user picks **Restore default content**, which restores only what is missing and never overwrites edits.

### 6.5 Paths and the development sandbox
- Release data: `~/.local/share/zinorexa/` (`zinorexa.db`, `backups/`), logs: `~/.local/state/zinorexa/logs/`.
- `ZINOREXA_HOME` overrides every location (used by `scripts/dev.sh` → `<project>/.dev-home`). Debug builds **refuse** the real directories unless `ZINOREXA_ALLOW_REAL_HOME=1`.
- One module (`app_paths.rs`) resolves every path. Nothing else builds a path.

### 6.6 Errors and logging
Typed errors (`thiserror`) serialised to the UI with a stable code and a friendly message. No `unwrap`/`expect`/`panic` in production code (lint-enforced). `tracing` with a size-capped rolling log file. **Never log command bodies or notes** (they may contain secrets).

### 6.7 Security
- Strict CSP, no remote content. Tauri capabilities granted per window and minimal. No fs/shell plugin exposed to the frontend. DevTools disabled in release.
- Input validation on every IPC handler; parameterised SQL only.
- Dependencies audited (`cargo audit`, `cargo deny`, `npm audit`) in CI and before each release.

### 6.8 Allowed child processes (nothing else may spawn)
1. The opener plugin (open data folder / links).
2. The update helper through `pkexec` (see §8).
3. Self-relaunch after an update.
A test must fail if any other spawn appears.

---

## 7. Backup and recovery

| Mechanism | Detail |
|---|---|
| **Automatic backups** | On startup if the last backup is > 24 h old. Rolling retention: 7 daily + 4 weekly (configurable). Stored in `…/zinorexa/backups/` |
| **Automatic safety snapshots** | Before: every migration, every update, every restore, bulk delete, "Restore default content", import-replace. Last 5 kept separately |
| **Format** | SQLite backup via the online-backup API, plus a manifest (app version, schema version, counts, SHA-256) |
| **Integrity** | `PRAGMA integrity_check` and checksum verified after creating and before restoring a backup |
| **Manual** | Settings → *Back up now*; *Export* to human-readable versioned JSON; *Import* (merge or replace) with a preview and conflict summary |
| **Restore** | Pick a backup → pre-restore snapshot of the current data → verify → atomic swap → app restarts |
| **Recovery mode** | If the database fails its integrity check at startup, show a calm recovery screen: restore latest good backup, open backup folder, export salvageable data |
| **Downgrade guard** | If the database schema is newer than the app, refuse to open it and offer restore. Never run old code on new data |
| **Atomic writes** | Files: write temp → fsync → rename. Database: transactions in WAL mode |
| **Trash** | 30-day recoverable deletes (§4.8) |

---

## 8. Update system and packaging

### 8.1 Principle
**dpkg/apt is the only thing that installs or changes files in `/usr`.** There are two *front doors* to the same upgrade, so the two methods can never disagree.

### 8.2 Front door A — APT repository (terminal)
- Public repository on **GitHub Pages** (`gh-pages` branch, built by CI): `pool/`, `dists/stable/…`, `Release`, `InRelease`, `Release.gpg`.
- Signed with a **dedicated GPG archive key** created by the **owner** (the agent never touches `~/.gnupg`; the private key lives only with the owner and as a GitHub Actions secret).
- Users get: `/etc/apt/keyrings/zinorexa.gpg` + `/etc/apt/sources.list.d/zinorexa.sources` (deb822 with `Signed-By`). The `.deb` ships both files as part of the package so a manual `.deb` install also enables future `apt upgrade`; the README documents exactly what is added and how to remove it. Users then run `sudo apt update && sudo apt upgrade`.
- Keep the last 5 versions in the pool.

### 8.3 Front door B — in-app update
1. **Check** (when online): at most once per day, or on demand, fetch a small `latest.json` (version, date, notes, `.deb` SHA-256) from the GitHub Pages site over HTTPS. The manifest is signed so a forged notification is rejected. No identifiers are sent; timeouts are short; failures are silent when automatic, clear when manual.
2. **Notify:** in-app banner plus a desktop notification: "Zinorexa X.Y.Z is available".
3. **Update now:** (a) automatic safety snapshot → (b) polkit prompt (graphical password dialog, the app never sees the password) → (c) a tiny root-owned **helper script** shipped by the package runs `apt-get update` for the Zinorexa source only and `apt-get install --only-upgrade zinorexa` → (d) progress lines streamed to the UI.
4. **Restart:** "Restart now" relaunches the new version (see AGENT.md §6 item 7). The new version runs migrations after an automatic backup.
5. **Failure handling:** clear message, no half state (apt is transactional per package), snapshot remains, manual command shown.
- The polkit policy allows only the fixed helper path with **no arguments from the app**. The helper is short, auditable, and reviewed by the owner and the Claude Project before merge.

### 8.4 Packaging
- Built with Tauri's `.deb` bundler, extended with `files` mappings (and `dpkg-deb` post-processing if needed) for: desktop entry, icons (hicolor + scalable SVG), AppStream metainfo, polkit policy, update helper, apt source file, archive keyring, `copyright` (DEP-5), changelog.
- Package metadata: name `zinorexa`, section `utils`, depends on the WebKitGTK/GTK runtime libraries resolved in M00/M07, `lintian` clean as far as reasonable (justify any ignored warning).
- Release flow (GitHub Actions on tag `vX.Y.Z`): build → test → `.deb` → checksum → sign → update APT repo + `latest.json` → attach assets to the GitHub Release. A local script (`scripts/build_release.sh`) mirrors it.
- Semantic versioning. `CHANGELOG.md` in Keep-a-Changelog format.

---

## 9. Quality bar ("no bugs or glitches", made measurable)

- Zero warnings: `cargo clippy -D warnings`, `cargo fmt --check`, strict TypeScript, ESLint, `svelte-check`.
- No `unwrap`/`expect`/`panic` in production Rust.
- Unit tests for services and repositories; integration tests on temp databases; seed validation tests; backup/restore round-trip tests; frontend component tests; Playwright viewport and keyboard tests.
- `cargo audit`, `cargo deny`, `npm audit` clean (or each finding justified).
- Performance targets, measured and reported (not promised): cold start to usable window ≤ 1 s, search < 50 ms at 5,000 entries, idle memory reported, lists virtualised above ~500 rows.
- Manual QA checklist (`docs/QA_CHECKLIST.md`) executed in M08 on the real window.
- Release gate: every blocker/major finding closed.

---

## 10. Milestones

General rules: one milestone per conversation; plan → owner says "proceed" → implement → report → review loop → "APPROVED" → git hand-off. Every milestone ends with `scripts/check_all.sh` passing and docs updated.

### M00 — Project initialisation and environment audit
**Goal:** a safe, reproducible foundation and proof the toolchain works.
**Deliverables**
- Environment audit table: OS release, session type, GNOME version, architecture, `rustc`, `cargo`, `rustup`, `rustfmt`, `clippy`, `node`, `npm`, `git`, C compiler, `pkg-config`, WebKitGTK 4.1 dev libs, GTK3 dev libs, AppIndicator lib, `librsvg`, `libssl-dev`, `patchelf`, `dpkg-dev`, `fakeroot`, `lintian`, `apt-utils`, `desktop-file-utils`, `polkit`/`pkexec`, `cargo-audit`, `cargo-deny`, Tauri CLI, `gnome-extensions` AppIndicator status. Report **present / missing / too old**.
- Missing items: sudo requests per AGENT.md §2.2 (with `apt-get -s` simulations); Rust tools via `cargo install` after stating what and why.
- Ask the owner for: GitHub username, copyright holder name, maintainer email (a GitHub noreply address is fine), confirm repo name `zinorexa`.
- Repo scaffold per §6.2 (folders may contain placeholder README lines), `LICENSE-MIT`, `LICENSE-APACHE` (correct text, owner's name and year), `README.md` skeleton, `SECURITY.md`, `CONTRIBUTING.md` (inbound = outbound licensing), `CHANGELOG.md`, `.gitignore` (excludes `target/`, `node_modules/`, `.dev-home/`, `.env*`, keys, Playwright browsers, build output), `.editorconfig`.
- Tauri v2 + Svelte 5 + TypeScript skeleton that builds and opens an empty window under Wayland.
- `scripts/dev.sh` (sandbox) and `scripts/check_all.sh`; lints configured to deny `unwrap` etc.
- `docs/DECISIONS.md`, initial `docs/ARCHITECTURE.md`, `docs/CLAUDE_INSTRUCTIONS.md` updated, `docs/milestones/M00_REPORT.md`.
**Acceptance**
- Audit table complete and honest; each missing tool resolved or consciously deferred.
- `scripts/check_all.sh` passes on the skeleton.
- Skeleton window opens via `scripts/dev.sh` (owner confirms).
- No writes outside the project except tool caches (agent states this explicitly).
- Licence files correct; `.gitignore` verified with `git check-ignore` on sample paths.
- Git hand-off printed (`git init -b main`, remote over HTTPS, first commit, tag `m00-approved`).
**Sudo expected:** build dependencies (apt), maybe AppIndicator extension package.

### M01 — Foundation: design system, app shell, data layer
**Deliverables:** tokens and themes (Light/Dark/System with live following, no startup flash), bundled fonts, **new SVG logo set** and generated icons, app shell (sidebar, header, search bar placeholder, dialogs, toasts, buttons, inputs, badges), responsive layout implementing §5.4, Settings page with the theme selector, SQLite layer (connection, WAL, migrations, `0001_initial.sql` for settings/schema), `app_paths.rs` with sandbox rules, error type, logging, strings module, `docs/DESIGN_SYSTEM.md`.
**Acceptance:** theme switch works in the real window and follows the desktop live (or the fallback is justified); contrast checked; Playwright screenshots at HD/FHD/QHD/4K viewports attached; debug build refuses real data dir; migrations idempotent and tested; logo readable at 16 px; no console errors.

### M02 — Commands core
**Deliverables:** migrations for categories, saved commands, tags, flag explanations; CRUD for categories and commands; editor with notes and flag explanations (token click pre-fill); list + detail UI; categories sidebar; types; placeholders dialog; danger and secret detection; copy UX; favourites and recents; soft delete, trash, restore, undo; duplicate; global search v1 (FTS5); keyboard map for these features.
**Acceptance:** all CRUD paths tested; copy proven on GNOME Wayland (paste into terminal and another app, including after hiding the window); danger confirm defaults to Cancel; placeholder substitution exact; search < 50 ms on a generated 5,000-row dataset (measured); every shortcut in §4.10 for these features works and is documented.

### M03 — Seed library and workflows
**Deliverables:** seed engine (§6.4), **150–250 curated Ubuntu 26.04 commands** across all categories (daily workflows, sudo installs, Bluetooth, Rust/Cargo, Git, grep/find, networking, disk, systemd, apt), version-check view with *Copy all*, smart views (Sudo, Dangerous, Installs, Version Checks), checklists with completion (`Space`/`Enter`), reset, built-in checklists, *Restore default content*.
**Acceptance:** seed validation tests (schema, unique keys, no secrets, dangerous ones flagged, every non-template command passes `bash -n` parsing **without executing**); idempotent re-seed; user edits survive seed upgrades; 20-entry accuracy sample in the report; commands touching coreutils or sudo flags verified against `sudo-rs`/uutils behaviour or marked unverified.

### M04 — Dictionary
**Deliverables:** migrations, CRUD, search, filters, see-also links, **≥ 300 seeded entries** (≥ 50 shortcuts, ≥ 250 terms, including `sudo-rs`, `uutils`, `Wayland`, `GNOME` era terms), A–Z navigation, trash integration.
**Acceptance:** counts verified by test; no duplicate terms; every entry has a meaning and a source hint; 20-entry accuracy sample; add/edit/delete/restore tested; global search includes dictionary.

### M05 — System integration
**Deliverables:** tray with menu, single instance, `--toggle`, close-to-tray, global shortcut `Ctrl+Alt+Z` via portal with graceful fallback and settings guidance, autostart via path resolver, notification infrastructure, in-app shortcut registry + cheat sheet (`?`), settings for all of these.
**Acceptance:** each behaviour demonstrated and documented as ✅/❓ with owner manual steps; shortcut works from another app on real GNOME Wayland (owner check) or the fallback is proven; no writes to the real autostart folder in dev; app ID consistency verified.

### M06 — Backup and recovery
**Deliverables:** everything in §7 including export/import JSON, restore, recovery mode, downgrade guard, retention, settings UI.
**Acceptance:** round-trip tests (backup → corrupt → restore); import preview and conflict handling tested; automatic snapshots verified before migrations/restore/bulk delete; recovery screen reachable by simulating corruption in the sandbox; atomic-write tests.

### M07 — Packaging and updates
**Deliverables:** `.deb` build with all extra files, APT repository generator, signing flow documented (owner generates key), update checker with signed manifest, in-app update flow with polkit helper, restart, settings UI, GitHub Actions `ci.yml` and `release.yml`, `docs/UPDATE_SYSTEM.md`, `docs/RELEASE_GUIDE.md`.
**Acceptance:** `.deb` installs, runs, upgrades and removes cleanly on the owner's machine (owner runs the sudo steps); `lintian` results reported; update from version A to B demonstrated both ways (apt and in-app); forged manifest rejected (test); helper script reviewed; uninstall leaves user data intact.

### M08 — Hardening and QA
**Deliverables:** full test pass, `cargo audit`/`deny`/`npm audit`, accessibility pass, resolution matrix screenshots, performance measurements, `docs/QA_CHECKLIST.md` executed, bug fixes, UX polish.
**Acceptance:** all quality-bar items in §9; every blocker/major closed; owner manual QA signed off.

### M09 — Release and GitHub
**Deliverables:** polished `README.md` (features, screenshots placeholders, install via APT and `.deb`, build from source, data locations, backup/restore, updates, shortcuts, Wayland and tray troubleshooting, privacy statement, licence), `THIRD_PARTY_NOTICES.md` (including fonts OFL), `CHANGELOG.md`, `SECURITY.md`, issue/PR templates, version `1.0.0`, final git hand-off and GitHub Pages / release setup steps for the owner.
**Acceptance:** fresh-clone build instructions verified; licences complete; release checklist done; tag `v1.0.0` commands printed.

---

## 11. Seed content standards

**Commands** (150–250): each has `seed_key`, title, category, type, body, description, flags, tags, optional note and flag explanations, `verified_on: "ubuntu-26.04"` or `"unverified"`.
- Debian/Ubuntu only. Prefer safe examples; use placeholders (`{{path}}`) instead of real paths.
- Dangerous commands flagged and explained.
- Any command whose behaviour differs under `sudo-rs` or uutils must say so in the note.
- Never invent flags. Verify with `--help`/`man` (read-only) or mark unverified.

```json
{
  "seed_key": "git.status.short",
  "title": "Short status with branch",
  "category": "git",
  "type": "one_liner",
  "body": "git status -sb",
  "description": "Compact working-tree status including the current branch.",
  "requires_sudo": false,
  "is_dangerous": false,
  "tags": ["status", "daily"],
  "flag_explanations": [
    {"token": "-s", "explanation": "short, two-column format"},
    {"token": "-b", "explanation": "show branch and tracking info"}
  ],
  "verified_on": "ubuntu-26.04",
  "version": 1
}
```

**Dictionary** (≥ 300): short, plain-language, technically accurate, no invented facts, no marketing tone, no copied text from other sources.

```json
{
  "seed_key": "term.inode",
  "term": "inode",
  "kind": "term",
  "category": "filesystem",
  "meaning": "A filesystem record that stores a file's metadata (owner, permissions, size, timestamps, data locations) but not its name.",
  "example": "ls -i",
  "see_also": ["term.hard-link", "term.symlink"],
  "source_hint": "man 7 inode",
  "version": 1
}
```
Suggested mix: shell and terminal shortcuts, filesystem, permissions, processes, signals, systemd, package management, networking, storage, kernel and boot, shell scripting, Git basics, Rust/Cargo basics, desktop/Wayland, and Ubuntu 26.04 specifics.

The reviewer spot-checks a random 20-entry sample at each seed milestone; failures trigger a full pass over that file.

---

## 12. Documentation and GitHub

- Public repo, HTTPS. Owner runs all write git commands, guided by the agent at the end of each approved milestone.
- Conventional Commits, tag `mXX-approved` per milestone, `vX.Y.Z` per release.
- README is written for strangers: what it is, screenshots, install (APT and `.deb`), update, data locations, privacy ("no telemetry; one optional update check"), shortcuts, troubleshooting, contributing, licence.
- `docs/CLAUDE_INSTRUCTIONS.md` is updated at the end of every milestone and re-uploaded to the Claude Project by the owner.

---

## 13. Risk register

| Risk | Mitigation |
|---|---|
| Global shortcut unavailable under Wayland | Portal implementation, `--toggle` fallback, clear settings guidance, owner verification |
| GNOME hides tray icons without AppIndicator | Detect and explain in Settings and README; all functions remain reachable in the window |
| Clipboard behaves differently on Wayland | Prove in M02; document quit-after-copy behaviour |
| `sudo-rs` / uutils differ from GNU tools | Verify each affected seed command; document differences in notes |
| WebKitGTK rendering quirks | Test on real window each milestone; document any workaround |
| Update helper runs as root | Fixed path, no arguments, tiny and reviewed, polkit-gated |
| Signing key mishandled | Owner-held key, CI secret, never in repo, documented rotation |
| Scope creep or agent drift | One milestone per conversation, approval gates, reviewer checks |
| Seed inaccuracy (hallucination) | Verification rules, bash `-n` parsing, source hints, review samples |
| Data loss | Backups, snapshots, trash, atomic writes, downgrade guard |

---

## 14. Amendments

*(Empty. The agent records owner-approved changes here with date and reason. Never edit sections above silently.)*

| Date | Section | Change | Reason |
|---|---|---|---|
| — | — | — | — |

---

## 15. Milestone status

| Milestone | Status | Date | Tag |
|---|---|---|---|
| M00 Initialisation | APPROVED | 2026-12-07 | m00-approved |
| M01 Foundation | NOT_STARTED | — | — |
| M02 Commands core | NOT_STARTED | — | — |
| M03 Seed library and workflows | NOT_STARTED | — | — |
| M04 Dictionary | NOT_STARTED | — | — |
| M05 System integration | NOT_STARTED | — | — |
| M06 Backup and recovery | NOT_STARTED | — | — |
| M07 Packaging and updates | NOT_STARTED | — | — |
| M08 Hardening and QA | NOT_STARTED | — | — |
| M09 Release and GitHub | NOT_STARTED | — | — |
