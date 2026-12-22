#!/usr/bin/env bash
# Copies the published QuickPod docs (docs.quickpod.io, source repo data.quickpod)
# into docs.quickpod/ so the assistant can read them from this public repository.
# Markdown only; images are left out.
#
# Usage: ./sync-docs.sh [path-to-data.quickpod-checkout] [git-ref]
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="${1:-$HERE/../data.quickpod}"
REF="${2:-origin/main}"
DEST="$HERE/docs.quickpod"

git -C "$SRC" rev-parse --verify --quiet "$REF^{commit}" >/dev/null || {
	echo "ref $REF not found in $SRC" >&2
	exit 1
}

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
git -C "$SRC" archive "$REF" docs | tar -x -C "$tmp"

rm -rf "$DEST"
mkdir -p "$DEST"
(cd "$tmp/docs" && find . -name '*.md' ! -name SUMMARY.md -print0 | cpio -0 -pdm --quiet "$DEST")

{
	echo "Snapshot of the published QuickPod docs (https://docs.quickpod.io)."
	echo "Source commit: $(git -C "$SRC" rev-parse --short "$REF") ($(git -C "$SRC" log -1 --format=%ad --date=short "$REF"))"
	echo "Do not edit here: change the docs, then run sync-docs.sh."
} > "$DEST/SNAPSHOT.txt"

echo "synced $(find "$DEST" -name '*.md' | wc -l) pages from $REF"
