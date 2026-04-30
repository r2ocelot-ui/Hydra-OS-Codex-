#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

if ! command -v lb >/dev/null 2>&1; then
  echo "live-build is not installed; removing only common local build directories is skipped." >&2
  exit 0
fi

if [[ "${EUID}" -eq 0 ]]; then
  lb clean --purge
else
  sudo lb clean --purge
fi

