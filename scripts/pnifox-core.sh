#!/usr/bin/env bash
set -euo pipefail

REPO="hiddenpni-maker/pnifox-core"
BIN_NAME="pnifox-core"

detect_target() {
  local os arch
  os="$(uname -s | tr '[:upper:]' '[:lower:]')"
  arch="$(uname -m)"

  if [ -n "${PREFIX:-}" ] && [[ "$PREFIX" == *"com.termux"* ]]; then
    os="android"
  fi

  case "$arch" in
    x86_64|amd64) arch="amd64" ;;
    aarch64|arm64) arch="arm64" ;;
    armv7l|armv7*) arch="armv7" ;;
    *) echo "Unsupported architecture: $arch" >&2; exit 1 ;;
  esac

  echo "${os}-${arch}"
}

install_dir() {
  if [ -n "${PREFIX:-}" ] && [ -d "$PREFIX/bin" ]; then
    echo "$PREFIX/bin"
  elif [ -w "/usr/local/bin" ]; then
    echo "/usr/local/bin"
  else
    mkdir -p "$HOME/.local/bin"
    echo "$HOME/.local/bin"
  fi
}

cmd="${1:-install}"
case "$cmd" in
  install|update)
    TARGET="$(detect_target)"
    DEST="$(install_dir)"
    TMP_DIR="$(mktemp -d)"
    trap 'rm -rf "$TMP_DIR"' EXIT

    ASSET="pnifox-core-${TARGET}.tar.gz"
    BASE_URL="https://github.com/${REPO}/releases/latest/download"
    echo "[*] Downloading ${ASSET}..."
    curl -fsSL "${BASE_URL}/${ASSET}" -o "${TMP_DIR}/${ASSET}"
    curl -fsSL "${BASE_URL}/SHA256SUMS.txt" -o "${TMP_DIR}/SHA256SUMS.txt"

    echo "[*] Verifying SHA-256 checksum..."
    (cd "$TMP_DIR" && grep " ${ASSET}\$" SHA256SUMS.txt | sha256sum -c -)

    tar -xzf "${TMP_DIR}/${ASSET}" -C "$TMP_DIR"
    install -m 755 "${TMP_DIR}/${BIN_NAME}" "${DEST}/${BIN_NAME}"
    echo "[+] Installed ${BIN_NAME} to ${DEST}/${BIN_NAME}"
    echo "Run: ${BIN_NAME} --mode proxy --native-masque=true --autopilot=true --bind 127.0.0.1:10820"
    ;;
  uninstall)
    DEST="$(install_dir)"
    rm -f "${DEST}/${BIN_NAME}"
    echo "[+] Removed ${DEST}/${BIN_NAME}"
    ;;
  *)
    echo "Usage: $0 [install|update|uninstall]" >&2
    exit 1
    ;;
esac
