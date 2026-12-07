# Zinorexa Architecture

> **Status:** Initial skeleton (Milestone M00). Subsystems described below match `docs/BLUEPRINT.md` §6 and will be implemented incrementally across Milestones M01–M07.

## 1. High-Level Layers

```
Svelte 5 UI (src/)
   │  (only via src/lib/services/ipc.ts)
   ▼
Tauri v2 IPC Handlers (src-tauri/src/ipc/)         [thin wrappers, input validation]
   │
   ▼
Services (src-tauri/src/services/)                 [business rules, transactions]
   │
   ▼
Repositories (src-tauri/src/database/repositories/) [parameterised SQL]
   │
   ▼
SQLite via rusqlite (bundled, WAL mode, FTS5)
```

## 2. Core Design Constraints

- **Copy-only:** No code path may execute user-saved shell commands. Only the Blueprint §6.8 child processes (opener plugin, fixed polkit update helper, self-relaunch after update) will ever be permitted.
- **Offline-first:** Strict CSP, bundled fonts and icons (added in M01), zero telemetry, zero remote assets.
- **Development sandbox:** `scripts/dev.sh` sets `ZINOREXA_HOME=<repo>/.dev-home` and project-local `XDG_DATA_HOME`, `XDG_CONFIG_HOME`, `XDG_STATE_HOME`, `XDG_CACHE_HOME` while preserving `XDG_RUNTIME_DIR`, `WAYLAND_DISPLAY`, and D-Bus session variables.
- **Error & lint discipline:** Production Rust code denies `clippy::unwrap_used`, `clippy::expect_used`, `clippy::panic`, `clippy::todo`, `clippy::unimplemented`, and `clippy::dbg_macro` (allowed only in test code).

## 3. Current M00 Skeleton

In M00, only the minimal Tauri v2 + Svelte 5 + TypeScript + Vite shell is wired:
- `src/app/main.ts` mounts `src/app/App.svelte`.
- `src/lib/strings/en.ts` holds UI strings.
- `src-tauri/src/main.rs` invokes `zinorexa_lib::run()` in `src-tauri/src/lib.rs`, opening the single main window configured in `src-tauri/tauri.conf.json` with identifier `io.github.zeyorem_git.zinorexa`.
- All remaining §6.2 folders exist as scaffold placeholders to be populated in their respective milestones.
