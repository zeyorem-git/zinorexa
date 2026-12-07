#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

export ZINOREXA_HOME="$PROJECT_ROOT/.dev-home"
export XDG_DATA_HOME="$ZINOREXA_HOME/data"
export XDG_CONFIG_HOME="$ZINOREXA_HOME/config"
export XDG_STATE_HOME="$ZINOREXA_HOME/state"
export XDG_CACHE_HOME="$ZINOREXA_HOME/cache"
export PLAYWRIGHT_BROWSERS_PATH="$PROJECT_ROOT/e2e/.playwright-browsers"

# Never override XDG_RUNTIME_DIR, WAYLAND_DISPLAY, or D-Bus session variables.
mkdir -p "$XDG_DATA_HOME" "$XDG_CONFIG_HOME" "$XDG_STATE_HOME" "$XDG_CACHE_HOME"

exec cargo tauri dev "$@"
