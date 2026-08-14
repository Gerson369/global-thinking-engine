#!/usr/bin/env bash
# Global Thinking Engine - one-click installer (Linux / macOS / WSL / Git Bash)
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.sh | bash
# Custom target directory:
#   SKILL_DIR=/path/to/skills bash install.sh
set -euo pipefail

REPO="Gerson369/global-thinking-engine"
SKILL_NAME="thinking-engine"
VERSION="${SKILL_VERSION:-v6.0.0}"

# Resolve skills directory: env override > CODEX_HOME > ~/.codex/skills
if [ -n "${SKILL_DIR:-}" ]; then
  TARGET_DIR="${SKILL_DIR%/}/${SKILL_NAME}"
elif [ -n "${CODEX_HOME:-}" ]; then
  TARGET_DIR="${CODEX_HOME%/}/skills/${SKILL_NAME}"
else
  TARGET_DIR="${HOME}/.codex/skills/${SKILL_NAME}"
fi

echo "==> Global Thinking Engine ${VERSION} installer"

# Need one downloader
if command -v curl >/dev/null 2>&1; then
  FETCH="curl -fsSL"
elif command -v wget >/dev/null 2>&1; then
  FETCH="wget -qO-"
else
  echo "Error: curl or wget is required." >&2
  exit 1
fi

# Need one extractor: unzip, or python as fallback
USE_PYTHON=0
if command -v unzip >/dev/null 2>&1; then
  :
elif command -v python3 >/dev/null 2>&1; then
  USE_PYTHON=1
elif command -v python >/dev/null 2>&1; then
  USE_PYTHON=1
else
  echo "Error: unzip or python is required." >&2
  exit 1
fi

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

# Resolve download URL: prefer the pinned version, fall back to latest release asset
URL="$($FETCH "https://api.github.com/repos/${REPO}/releases/tags/${VERSION}" \
  | sed -n 's/.*"browser_download_url": *"\([^"]*\.zip\)".*/\1/p' | grep "${SKILL_NAME}" | head -1 || true)"
if [ -z "$URL" ]; then
  URL="$($FETCH "https://api.github.com/repos/${REPO}/releases/latest" \
    | sed -n 's/.*"browser_download_url": *"\([^"]*\.zip\)".*/\1/p' | grep "${SKILL_NAME}" | head -1 || true)"
fi
if [ -z "$URL" ]; then
  echo "Error: could not resolve a release asset URL. Check network/proxy or visit:" >&2
  echo "       https://github.com/${REPO}/releases" >&2
  exit 1
fi
echo "==> Downloading ${URL}"

ZIP="$TMPDIR/${SKILL_NAME}.zip"
$FETCH -o "$ZIP" "$URL" 2>/dev/null || $FETCH "$URL" > "$ZIP"

echo "==> Extracting and verifying package layout"
EXTRACT="$TMPDIR/extract"
mkdir -p "$EXTRACT"
if [ "$USE_PYTHON" = "0" ]; then
  unzip -q "$ZIP" -d "$EXTRACT"
else
  PYBIN="$(command -v python3 || command -v python)"
  "$PYBIN" -c "import zipfile,sys; zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])" "$ZIP" "$EXTRACT"
fi
if [ ! -d "$EXTRACT/$SKILL_NAME" ]; then
  echo "Error: ZIP does not contain a single '${SKILL_NAME}/' root directory." >&2
  exit 1
fi
if [ ! -f "$EXTRACT/$SKILL_NAME/SKILL.md" ]; then
  echo "Error: SKILL.md missing after extraction." >&2
  exit 1
fi

echo "==> Installing to ${TARGET_DIR}"
mkdir -p "$(dirname "$TARGET_DIR")"
rm -rf "$TARGET_DIR"
cp -r "$EXTRACT/$SKILL_NAME" "$TARGET_DIR"

VER="$(cat "$TARGET_DIR/VERSION" 2>/dev/null || echo unknown)"
echo ""
echo "Done. Global Thinking Engine ${VER} installed at:"
echo "  ${TARGET_DIR}"
echo ""
echo "If your host uses a different skills directory, re-run with:"
echo "  SKILL_DIR=/your/skills/dir bash install.sh"
echo "Then invoke with: \$thinking-engine"
