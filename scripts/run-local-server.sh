#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [[ ! -x ".venv/bin/python" ]]; then
  echo "Missing .venv. Create it with: python3 -m venv .venv && .venv/bin/pip install \"lightrag-hku[api]\""
  exit 1
fi

exec .venv/bin/python -I -c 'from lightrag.api.lightrag_server import main; main()' "$@"
