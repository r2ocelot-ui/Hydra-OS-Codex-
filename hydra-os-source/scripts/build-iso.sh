#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

HYDRA_SUITE="${HYDRA_SUITE:-trixie}"
HYDRA_ARCH="${HYDRA_ARCH:-amd64}"
HYDRA_IMAGE_NAME="${HYDRA_IMAGE_NAME:-hydra-os-v1-${HYDRA_SUITE}-${HYDRA_ARCH}}"
HYDRA_MIRROR="${HYDRA_MIRROR:-http://deb.debian.org/debian/}"
HYDRA_SECURITY_MIRROR="${HYDRA_SECURITY_MIRROR:-http://security.debian.org/debian-security/}"

need_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Missing command: $1" >&2
    echo "Install dependencies with: sudo scripts/install-build-deps.sh" >&2
    exit 1
  fi
}

run_root() {
  if [[ "${EUID}" -eq 0 ]]; then
    "$@"
  else
    sudo "$@"
  fi
}

need_command lb

echo "Hydra OS build"
echo "  suite: ${HYDRA_SUITE}"
echo "  arch:  ${HYDRA_ARCH}"
echo "  name:  ${HYDRA_IMAGE_NAME}"

run_root lb clean --purge

lb config \
  --mode debian \
  --distribution "${HYDRA_SUITE}" \
  --architectures "${HYDRA_ARCH}" \
  --archive-areas "main contrib non-free non-free-firmware" \
  --binary-images iso-hybrid \
  --image-name "${HYDRA_IMAGE_NAME}" \
  --debian-installer false \
  --apt-recommends true \
  --memtest none \
  --mirror-bootstrap "${HYDRA_MIRROR}" \
  --mirror-chroot "${HYDRA_MIRROR}" \
  --mirror-binary "${HYDRA_MIRROR}" \
  --mirror-binary-security "${HYDRA_SECURITY_MIRROR}" \
  --bootappend-live "boot=live components quiet splash locales=es_ES.UTF-8 keyboard-layouts=es timezone=Europe/Madrid"

run_root lb build

echo "Build finished. Look for ${HYDRA_IMAGE_NAME}.iso in ${ROOT_DIR}."

