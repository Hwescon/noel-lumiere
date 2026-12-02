#!/usr/bin/env bash
# NOEL LUMIERE - local server (camera / hand-control needs http, not file://)
cd "$(dirname "$0")"
PORT="${PORT:-8000}"
URL="http://localhost:${PORT}/index.html"
if command -v xdg-open >/dev/null 2>&1; then (sleep 1; xdg-open "$URL") &
elif command -v open >/dev/null 2>&1; then (sleep 1; open "$URL") &
else echo "open $URL"; fi
echo "Serving $URL  (Ctrl+C to stop)"
exec python3 -m http.server "$PORT"