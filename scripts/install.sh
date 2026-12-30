#!/bin/sh
# strata Linux / macOS installer
# Usage: curl -fsSL https://raw.githubusercontent.com/KnightShadows/strata/main/scripts/install.sh | sh
set -eu

REPO="KnightShadows/strata"
INSTALL_DIR="${STRATA_INSTALL_DIR:-$HOME/.local/bin}"

OS="$(uname -s)"
case "$OS" in
  Linux)  ASSET="strata-linux-x86_64.tar.gz" ;;
  Darwin) ASSET="strata-macos-arm64.tar.gz" ;;
  *)
    echo "error: unsupported OS '$OS' (supported: Linux, macOS)" >&2
    exit 1
    ;;
esac

echo "Fetching latest strata release from https://github.com/$REPO ..."
TAG="$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)"
if [ -z "$TAG" ]; then
  echo "error: could not determine latest release tag" >&2
  exit 1
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

BASE_URL="https://github.com/$REPO/releases/download/$TAG"
echo "Downloading $ASSET ($TAG) ..."
curl -fsSL "$BASE_URL/$ASSET" -o "$TMP_DIR/$ASSET"

if curl -fsSL "$BASE_URL/SHA256SUMS.txt" -o "$TMP_DIR/SHA256SUMS.txt" 2>/dev/null; then
  EXPECTED="$(grep " $ASSET\$" "$TMP_DIR/SHA256SUMS.txt" | awk '{print $1}' | head -n 1 || true)"
  if [ -n "$EXPECTED" ]; then
    if command -v sha256sum >/dev/null 2>&1; then
      ACTUAL="$(sha256sum "$TMP_DIR/$ASSET" | awk '{print $1}')"
    elif command -v shasum >/dev/null 2>&1; then
      ACTUAL="$(shasum -a 256 "$TMP_DIR/$ASSET" | awk '{print $1}')"
    else
      ACTUAL=""
    fi
    if [ -n "$ACTUAL" ] && [ "$EXPECTED" != "$ACTUAL" ]; then
      echo "error: SHA-256 mismatch for $ASSET (expected $EXPECTED, got $ACTUAL)" >&2
      exit 1
    fi
    [ -n "$ACTUAL" ] && echo "Verified SHA-256: $ACTUAL"
  fi
fi

mkdir -p "$TMP_DIR/extract" "$INSTALL_DIR"
tar -xzf "$TMP_DIR/$ASSET" -C "$TMP_DIR/extract"
install -m 755 "$TMP_DIR/extract/strata" "$INSTALL_DIR/strata"

echo "Installed strata ($TAG) -> $INSTALL_DIR/strata"
case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *) echo "Add $INSTALL_DIR to your PATH (e.g., export PATH=\"$INSTALL_DIR:\$PATH\")." ;;
esac
