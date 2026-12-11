#!/usr/bin/env bash
# Installs the site archive that upload.sh copied to the server, as a new release.
#
# Each run unpacks into its own timestamped folder (down to the second), then points the
# clifton.io link at it in one step, so the site is never half-updated or missing. Earlier
# releases stay on the server; to roll back, point the link at an older folder.
set -euo pipefail

ARCHIVE="${ARCHIVE:-$HOME/site.tar.gz}"
RELEASES_DIR="${RELEASES_DIR:-/srv/clifton.io-releases}"
SITE_LINK="${SITE_LINK:-/srv/clifton.io}"

RELEASE="$RELEASES_DIR/$(date +"%Y-%m-%d_%H%M%S")"

if [ ! -f "$ARCHIVE" ]; then
  echo "No archive at $ARCHIVE; run upload.sh first." >&2
  exit 1
fi

echo "MAKING DIRECTORY $RELEASE"
mkdir "$RELEASE"  # no -p: fails rather than mixing into an existing release

echo "EXTRACTING CONTENT"
tar -xzf "$ARCHIVE" -C "$RELEASE"

echo "POINTING $SITE_LINK TO $RELEASE"
# Make the new link beside the old one, then rename it over the old one: a rename is atomic,
# so visitors get either the old release or the new one, never nothing.
ln -sfn "$RELEASE" "$SITE_LINK.new"
mv -T "$SITE_LINK.new" "$SITE_LINK"

rm "$ARCHIVE"
echo "INSTALL COMPLETE"
