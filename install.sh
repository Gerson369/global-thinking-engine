#!/usr/bin/env bash
# Global Thinking Engine - one-click installer (Linux / macOS / WSL / Git Bash)
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.sh | bash
#
# Environment variables:
#   SKILL_DIR      Custom skills directory (highest priority; skill goes to $SKILL_DIR/thinking-engine)
#   CODEX_HOME     Codex home directory (skill goes to $CODEX_HOME/skills/thinking-engine)
#                  Priority: SKILL_DIR > CODEX_HOME > ~/.codex/skills
#   SKILL_VERSION  Exact version tag to install, e.g. v6.0.0. If set, the script installs
#                  ONLY that version and errors out if it does not exist (no fallback).
#                  If unset, installs the latest stable (non-draft, non-prerelease) release.
#   GTE_LOCAL_ZIP  (testing aid) path to a local ZIP; skips download/SHA lookup. Used by tests.
#
# Uninstall:
#   rm -rf ~/.codex/skills/thinking-engine
#   (or the thinking-engine subdirectory inside your custom SKILL_DIR / CODEX_HOME/skills)
#   NEVER delete the whole ~/.codex, ~/.codex/skills or SKILL_DIR directory.
#
# Safety properties:
#   - no sudo, no admin rights, no system directories, no shell config changes
#   - downloads to and extracts inside a temp dir that is always cleaned up on exit
#   - verifies SHA-256 against the release's SHA256SUMS before extraction (when available)
#   - rejects ZIPs with absolute paths or ../ path traversal
#   - only ever writes/removes the thinking-engine directory itself
#   - backs up an existing installation and restores it if the new install fails

set -euo pipefail

REPO="Gerson369/global-thinking-engine"
SKILL_NAME="thinking-engine"

# ---------- helpers ----------

die() { echo "Error: $*" >&2; exit 1; }

fetch() {
  # $FETCH is defined below
  if [ "$FETCH" = "curl -fsSL" ]; then curl -fsSL "$1";
  else wget -qO- "$1"; fi
}

fetch_to() { # fetch_to URL DEST
  if [ "$FETCH" = "curl -fsSL" ]; then curl -fsSL -o "$2" "$1";
  else wget -qO "$2" "$1"; fi
}

sha256_of() { # sha256_of FILE -> prints lowercase hex
  if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | awk '{print $1}'
  elif command -v shasum >/dev/null 2>&1; then shasum -a 256 "$1" | awk '{print $1}'
  else echo ""; fi
}

# ---------- downloader / extractor availability ----------

if command -v curl >/dev/null 2>&1; then FETCH="curl -fsSL"
elif command -v wget >/dev/null 2>&1; then FETCH="wget -qO-"
else die "curl or wget is required"; fi

HAS_HASH=0; hash_cmd=""
if command -v sha256sum >/dev/null 2>&1; then HAS_HASH=1
elif command -v shasum >/dev/null 2>&1; then HAS_HASH=1
else echo "Warning: no sha256 tool found; hash verification will be skipped." >&2; fi

PYBIN=""
if command -v python3 >/dev/null 2>&1; then PYBIN="$(command -v python3)"
elif command -v python >/dev/null 2>&1; then PYBIN="$(command -v python)"; fi

HAVE_UNZIP=0
command -v unzip >/dev/null 2>&1 && HAVE_UNZIP=1
[ -z "$PYBIN" ] && [ "$HAVE_UNZIP" = "0" ] && die "unzip or python is required"

# ---------- resolve target directory ----------
# Priority: SKILL_DIR > CODEX_HOME > ~/.codex/skills

TARGET_BASE=""
SOURCE_OF_PATH=""
if [ -n "${SKILL_DIR:-}" ]; then
  TARGET_BASE="${SKILL_DIR%/}"
  SOURCE_OF_PATH="SKILL_DIR"
elif [ -n "${CODEX_HOME:-}" ]; then
  TARGET_BASE="${CODEX_HOME%/}/skills"
  SOURCE_OF_PATH="CODEX_HOME/skills"
else
  TARGET_BASE="${HOME}/.codex/skills"
  SOURCE_OF_PATH="default (~/.codex/skills)"
fi
TARGET_DIR="${TARGET_BASE}/${SKILL_NAME}"

# ---------- temp workspace ----------

TMPDIR_WORK="$(mktemp -d)"
# On Git Bash / MSYS, mktemp returns a POSIX path (/tmp/...) that native Windows
# curl/wget cannot write to. Convert to a mixed path (C:/...) that both work with.
if command -v cygpath >/dev/null 2>&1; then
  _WINPATH="$(cygpath -m "$TMPDIR_WORK" 2>/dev/null || true)"
  [ -n "$_WINPATH" ] && TMPDIR_WORK="$_WINPATH"
fi
CLEANED=0
cleanup() {
  [ "$CLEANED" = "1" ] && return
  CLEANED=1
  rm -rf "$TMPDIR_WORK" 2>/dev/null || true
}
trap cleanup EXIT

# ---------- resolve release ----------

ZIP_PATH="${GTE_LOCAL_ZIP:-}"
SUMS_PATH="${GTE_LOCAL_SUMS:-}"
REQUESTED_VERSION="${SKILL_VERSION:-}"

if [ -n "$ZIP_PATH" ]; then
  # testing mode: use local zip
  [ -f "$ZIP_PATH" ] || die "GTE_LOCAL_ZIP not found: $ZIP_PATH"
  TAG="${REQUESTED_VERSION:-v6.0.0}"
  echo "==> Testing mode: using local ZIP $ZIP_PATH (assumed tag $TAG)"
else
  API_BASE="https://api.github.com/repos/${REPO}/releases"
  if [ -n "$REQUESTED_VERSION" ]; then
    echo "==> Resolving release ${REQUESTED_VERSION} (strict, no fallback)"
    RELEASE_JSON="$(fetch "${API_BASE}/tags/${REQUESTED_VERSION}" || true)"
    echo "$RELEASE_JSON" | grep -q '"id"' || die "version ${REQUESTED_VERSION} not found (no fallback to other versions)"
    echo "$RELEASE_JSON" | grep -q '"draft": *true' && die "version ${REQUESTED_VERSION} is a draft release"
  else
    echo "==> Resolving latest stable release (drafts and prereleases ignored)"
    RELEASE_JSON="$(fetch "${API_BASE}/latest" || true)"
    echo "$RELEASE_JSON" | grep -q '"id"' || die "could not reach GitHub API (check network/proxy)"
  fi
  TAG="$(echo "$RELEASE_JSON" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -1)"
  [ -n "$TAG" ] || die "could not parse release tag"
  ZIP_URL="$(echo "$RELEASE_JSON" | sed -n 's/.*"browser_download_url": *"\([^"]*\.zip\)".*/\1/p' | grep "${SKILL_NAME}" | head -1)"
  [ -n "$ZIP_URL" ] || die "no ${SKILL_NAME} ZIP asset found on release ${TAG}"
  SUMS_URL="$(echo "$RELEASE_JSON" | sed -n 's/.*"browser_download_url": *"\([^"]*SHA256SUMS\)".*/\1/p' | head -1)"

  echo "==> Downloading ${ZIP_URL}"
  ZIP_PATH="$TMPDIR_WORK/$(basename "$ZIP_URL")"
  fetch_to "$ZIP_URL" "$ZIP_PATH" || die "download failed"

  if [ -n "$SUMS_URL" ]; then
    echo "==> Downloading SHA256SUMS for integrity verification"
    SUMS_PATH="$TMPDIR_WORK/SHA256SUMS"
    fetch_to "$SUMS_URL" "$SUMS_PATH" || die "SHA256SUMS download failed (release advertises it)"
  fi
fi

ZIP_NAME="$(basename "$ZIP_PATH")"

# ---------- SHA-256 verification (before extraction) ----------

HASH_VERIFIED=0
if [ -n "$SUMS_PATH" ]; then
  [ "$HAS_HASH" = "1" ] || die "release requires SHA-256 verification but no sha256 tool is available"
  EXPECTED="$(grep "${ZIP_NAME}" "$SUMS_PATH" | awk '{print $1}' | head -1)"
  [ -n "$EXPECTED" ] || die "SHA256SUMS has no entry for ${ZIP_NAME}"
  ACTUAL="$(sha256_of "$ZIP_PATH")"
  [ "$ACTUAL" = "$EXPECTED" ] || die "SHA-256 mismatch: expected ${EXPECTED}, got ${ACTUAL} — aborting; existing installation (if any) is untouched"
  echo "==> SHA-256 verified: ${ACTUAL}"
  HASH_VERIFIED=1
else
  echo "==> Warning: no SHA256SUMS asset on this release; performing STRUCTURAL CHECKS ONLY (no hash verification)"
fi

# ---------- ZIP path safety (before extraction) ----------

if [ "$HAVE_UNZIP" = "1" ]; then
  ZIP_ENTRIES="$(unzip -Z1 "$ZIP_PATH")"
else
  ZIP_ENTRIES="$("$PYBIN" -c 'import zipfile,sys;print("\n".join(zipfile.ZipFile(sys.argv[1]).namelist()))' "$ZIP_PATH")"
fi
echo "$ZIP_ENTRIES" | grep -E '(^|/)(\.\.)(/|$)' >/dev/null && die "ZIP contains ../ path traversal entries"
echo "$ZIP_ENTRIES" | grep -E '^/|^[A-Za-z]:' >/dev/null && die "ZIP contains absolute path entries"
BAD_ROOTS="$(echo "$ZIP_ENTRIES" | grep -v '^$' | cut -d/ -f1 | sort -u | grep -v "^${SKILL_NAME}$" || true)"
[ -z "$BAD_ROOTS" ] || die "ZIP has entries outside the '${SKILL_NAME}/' root: $(echo "$BAD_ROOTS" | tr '\n' ' ')"
echo "==> ZIP path safety: OK (single ${SKILL_NAME}/ root, no traversal, no absolute paths)"

# ---------- extract ----------

EXTRACT="$TMPDIR_WORK/extract"
mkdir -p "$EXTRACT"
if [ "$HAVE_UNZIP" = "1" ]; then unzip -q "$ZIP_PATH" -d "$EXTRACT"
else "$PYBIN" -c 'import zipfile,sys; zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])' "$ZIP_PATH" "$EXTRACT"; fi
STAGED="$EXTRACT/$SKILL_NAME"

# ---------- structural verification ----------

[ -f "$STAGED/SKILL.md" ] || die "SKILL.md missing inside package"
SKILL_DECLARED_NAME="$(sed -n 's/^name:[[:space:]]*//p' "$STAGED/SKILL.md" | head -1 | tr -d '\"'"'"'[:space:]')"
[ "$SKILL_DECLARED_NAME" = "$SKILL_NAME" ] || die "SKILL.md declares name '${SKILL_DECLARED_NAME}', expected '${SKILL_NAME}'"
[ -f "$STAGED/VERSION" ] || die "VERSION file missing inside package"
PKG_VERSION="$(tr -d '[:space:]' < "$STAGED/VERSION")"
EXPECTED_PKG_VERSION="${TAG#v}"
[ "$PKG_VERSION" = "$EXPECTED_PKG_VERSION" ] || die "package VERSION is '${PKG_VERSION}' but release tag is '${TAG}'"
echo "==> Structure: OK (SKILL.md name=${SKILL_NAME}, VERSION=${PKG_VERSION} matches tag ${TAG})"

# ---------- install with backup / rollback ----------

HAD_PREVIOUS=0; BACKUP_DIR=""; REPLACED=0; RESTORED=0; BACKUP_KEPT=0
if [ -d "$TARGET_DIR" ]; then
  HAD_PREVIOUS=1
  OLD_VERSION="$(tr -d '[:space:]' < "$TARGET_DIR/VERSION" 2>/dev/null || echo unknown)"
  BACKUP_DIR="${TARGET_DIR}.bak.$$"
  echo "==> Existing installation found (v${OLD_VERSION}); backing up to ${BACKUP_DIR}"
  mv "$TARGET_DIR" "$BACKUP_DIR"
  if ! { mkdir -p "$(dirname "$TARGET_DIR")" && cp -r "$STAGED" "$TARGET_DIR"; }; then
    echo "Error: install failed; restoring previous version" >&2
    rm -rf "$TARGET_DIR"; mv "$BACKUP_DIR" "$TARGET_DIR"; RESTORED=1
    die "rollback complete; previous version kept"
  fi
  if [ -f "$TARGET_DIR/SKILL.md" ] && [ "$(tr -d '[:space:]' < "$TARGET_DIR/VERSION")" = "$PKG_VERSION" ]; then
    if rm -rf "$BACKUP_DIR" 2>/dev/null; then
      REPLACED=1
      echo "==> Replaced previous version; backup removed after verification"
    else
      REPLACED=1; BACKUP_KEPT=1
      echo "==> Replaced previous version; WARNING: backup could not be removed automatically - it is kept at ${BACKUP_DIR}"
    fi
  else
    echo "Error: post-install verification failed; restoring previous version" >&2
    rm -rf "$TARGET_DIR"; mv "$BACKUP_DIR" "$TARGET_DIR"; RESTORED=1
    die "rollback complete; previous version kept"
  fi
else
  mkdir -p "$TARGET_BASE"
  cp -r "$STAGED" "$TARGET_DIR" || die "install to ${TARGET_DIR} failed"
  [ -f "$TARGET_DIR/SKILL.md" ] || die "post-install verification failed (SKILL.md missing)"
fi

# ---------- summary ----------

FILES_INSTALLED="$(find "$TARGET_DIR" -type f | wc -l | tr -d ' ')"
echo ""
echo "============================================================"
echo "Install summary"
echo "  Installed version : ${PKG_VERSION} (tag ${TAG})"
echo "  Install directory : ${TARGET_DIR}"
echo "  Path source       : ${SOURCE_OF_PATH}"
echo "  Invocation name   : \$${SKILL_NAME}"
echo "  Files installed   : ${FILES_INSTALLED}"
echo "  Previous version  : $( [ "$HAD_PREVIOUS" = "1" ] && echo "yes" || echo "no")"
echo "  Replaced          : $( if [ "$REPLACED" = "1" ] && [ "$BACKUP_KEPT" = "1" ]; then echo "yes (backup kept at ${BACKUP_DIR})"; elif [ "$REPLACED" = "1" ]; then echo "yes (backup verified then removed)"; else echo "no"; fi )"
echo "  Rollback happened : $( [ "$RESTORED" = "1" ] && echo "yes" || echo "no")"
echo "  Temp dir cleanup : automatic (best-effort on exit)"
echo "  Verification      : $( [ "$HASH_VERIFIED" = "1" ] && echo "SHA-256 + structure" || echo "structure only (no SHA256SUMS asset)")"
echo "============================================================"
echo ""
echo "Uninstall anytime with:"
echo "  rm -rf \"${TARGET_DIR}\""
echo "(never delete the whole skills directory)"
