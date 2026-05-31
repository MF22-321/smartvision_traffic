#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PYTHON_BIN="/home/febrian/miniconda3/envs/traffic/bin/python"
UVICORN_BIN="/home/febrian/miniconda3/envs/traffic/bin/uvicorn"

if lsof -i :8001 -P -n >/dev/null 2>&1; then
  echo "AI service is already running on port 8001."
  lsof -i :8001 -P -n
  exit 0
fi

cd "${ROOT_DIR}/ai_service"
export YOLO_CONFIG_DIR="${YOLO_CONFIG_DIR:-/tmp/Ultralytics}"
exec "${UVICORN_BIN}" main:app --host 0.0.0.0 --port 8001
