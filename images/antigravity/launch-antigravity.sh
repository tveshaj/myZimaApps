#!/usr/bin/env bash
set -euo pipefail

# Wait briefly for XFCE desktop & window manager to settle
sleep 3

BIN=""
for candidate in antigravity-app antigravity /opt/Antigravity/antigravity /opt/antigravity-app/antigravity-app; do
  if command -v "$candidate" >/dev/null 2>&1; then
    BIN="$(command -v "$candidate")"
    break
  elif [ -x "$candidate" ]; then
    BIN="$candidate"
    break
  fi
done

if [ -z "$BIN" ]; then
  # Fallback: search /opt for the Electron binary
  BIN="$(find /opt -maxdepth 3 -type f -executable \( -iname "*antigravity*" \) 2>/dev/null | head -n 1 || true)"
fi

if [ -z "$BIN" ]; then
  echo "Antigravity binary not found" >&2
  exit 1
fi

exec "$BIN" --no-sandbox --disable-dev-shm-usage --disable-gpu-sandbox "$@"
