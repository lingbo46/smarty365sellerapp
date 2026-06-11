#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PRELOAD_DIR="${PROJECT_DIR}/.sdks/flutter/.pub-preload-cache"
PUB_HOSTED_DIR="${PROJECT_DIR}/.pub-cache/hosted/pub.dev"

if [ ! -d "${PRELOAD_DIR}" ]; then
  echo "Flutter preload cache not found: ${PRELOAD_DIR}" >&2
  exit 1
fi

mkdir -p "${PUB_HOSTED_DIR}"

for archive in "${PRELOAD_DIR}"/*.tar.gz; do
  name="$(basename "${archive}" .tar.gz)"
  dest="${PUB_HOSTED_DIR}/${name}"
  if [ -d "${dest}" ]; then
    continue
  fi
  mkdir -p "${dest}"
  tar -xzf "${archive}" -C "${dest}"
done

echo "Imported Flutter preload packages into ${PUB_HOSTED_DIR}"

