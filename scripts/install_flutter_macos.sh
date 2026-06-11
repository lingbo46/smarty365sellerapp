#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SDK_PARENT="${PROJECT_DIR}/.sdks"
FLUTTER_DIR="${SDK_PARENT}/flutter"
ZIP_PATH="${1:-}"
ZSHRC="${HOME}/.zshrc"

mkdir -p "${SDK_PARENT}"

if command -v flutter >/dev/null 2>&1; then
  echo "Flutter is already available:"
  flutter --version
  flutter doctor
  exit 0
fi

if [ -d "${FLUTTER_DIR}/bin" ]; then
  echo "Flutter SDK already exists at ${FLUTTER_DIR}"
elif [ -n "${ZIP_PATH}" ]; then
  if [ ! -f "${ZIP_PATH}" ]; then
    echo "Zip file not found: ${ZIP_PATH}" >&2
    exit 1
  fi
  echo "Installing Flutter from ${ZIP_PATH}"
  unzip -q "${ZIP_PATH}" -d "${SDK_PARENT}"
elif [ -f "${HOME}/Downloads/flutter_macos_arm64_stable.zip" ]; then
  echo "Installing Flutter from ${HOME}/Downloads/flutter_macos_arm64_stable.zip"
  unzip -q "${HOME}/Downloads/flutter_macos_arm64_stable.zip" -d "${SDK_PARENT}"
else
  echo "Downloading Flutter stable from GitHub"
  git clone https://github.com/flutter/flutter.git -b stable --depth 1 "${FLUTTER_DIR}"
fi

if [ ! -d "${FLUTTER_DIR}/bin" ]; then
  echo "Flutter SDK was not found at ${FLUTTER_DIR}/bin after install." >&2
  echo "If you used a zip file, make sure it extracts to a folder named flutter." >&2
  exit 1
fi

PATH_LINE="export PATH=\"${FLUTTER_DIR}/bin:\$PATH\""
if [ ! -f "${ZSHRC}" ] || ! grep -F "${FLUTTER_DIR}/bin" "${ZSHRC}" >/dev/null 2>&1; then
  {
    echo ""
    echo "# Flutter SDK for Smarty365 mobile app"
    echo "${PATH_LINE}"
  } >> "${ZSHRC}"
  echo "Added Flutter to ${ZSHRC}"
fi

export PATH="${FLUTTER_DIR}/bin:${PATH}"

flutter --version
flutter doctor

