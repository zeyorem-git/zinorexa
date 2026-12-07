#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_ROOT"

echo "==> cargo fmt --check"
cargo fmt --manifest-path src-tauri/Cargo.toml --all -- --check

echo "==> cargo clippy"
cargo clippy --manifest-path src-tauri/Cargo.toml --all-targets --all-features -- -D warnings

echo "==> cargo test"
cargo test --manifest-path src-tauri/Cargo.toml --all

echo "==> cargo audit"
cargo audit --file src-tauri/Cargo.lock

echo "==> cargo deny check"
cargo deny --manifest-path src-tauri/Cargo.toml check

echo "==> npm run lint"
npm run lint

echo "==> npm run check"
npm run check

echo "==> npm run test"
npm run test

echo "==> npm run build"
npm run build

echo "All checks passed."
