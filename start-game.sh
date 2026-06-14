#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
PORT="${PORT:-8000}"

if command -v python3 >/dev/null 2>&1; then
  PYTHON=python3
elif command -v python >/dev/null 2>&1; then
  PYTHON=python
else
  echo "لم أجد Python. افتح game3d.html مباشرة في المتصفح، أو ثبّت Python لتشغيل هذا السكربت."
  exit 1
fi

echo "شغّل اللعبة من هذا الرابط:"
echo "http://localhost:${PORT}/game3d.html"
echo
echo "لإيقاف السيرفر اضغط Ctrl+C"
"$PYTHON" -m http.server "$PORT"
