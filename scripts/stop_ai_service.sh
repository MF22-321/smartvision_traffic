#!/usr/bin/env bash
set -euo pipefail

pid="$(lsof -t -i :8001 || true)"
if [[ -z "${pid}" ]]; then
  echo "AI service is not running on port 8001."
  exit 0
fi

echo "Stopping AI service on port 8001: ${pid}"
kill ${pid}
