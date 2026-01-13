#!/bin/bash
set -e

PORT="${TTYD_PORT:-2288}"

if [ -z "$TTYD_USER" ] || [ -z "$TTYD_PASS" ]; then
  echo "[FATAL] TTYD_USER or TTYD_PASS not set"
  exit 1
fi

echo "[INFO] ttyd version: $(ttyd --version)"
echo "[INFO] listening on port: $PORT"

exec ttyd \
  -W \
  -p "$PORT" \
  -c "$TTYD_USER:$TTYD_PASS" \
  /bin/bash