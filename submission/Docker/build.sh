#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
sha256sum -c image.sha256
tmp=$(mktemp -d /tmp/l7-build.XXXXXX)
trap 'rm -f "$tmp/Dockerfile" "$tmp/rootfs.tar"; rmdir "$tmp"' EXIT
cp Dockerfile "$tmp"
tar -xOzf l7-crc-arm64.tar.gz layer.tar >"$tmp/rootfs.tar"
docker build --network=none -t l7-crc:rebuilt-arm64 "$tmp"
