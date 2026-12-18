#!/usr/bin/env bash
# Stage the Snipe Photo Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.snipephoto-nightly"
mv "$stage/bin/snipephoto" "$stage/bin/.snipephoto-nightly/snipephoto"
cp "$here/nightly-arch-launch.sh" "$stage/bin/snipephoto"
chmod 755 "$stage/bin/snipephoto"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
