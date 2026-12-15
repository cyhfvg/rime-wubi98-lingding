#!/usr/bin/env bash
set -euo pipefail

skin=$(cd "$(dirname "$0")" && pwd)
out=$(cd "$skin/.." && pwd)/lingding.cskin
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT

mkdir -p "$stage/lingding"
cp "$skin/config.yaml" "$stage/lingding/config.yaml"
for theme in light dark; do
  mkdir -p "$stage/lingding/$theme"
  cp "$skin/$theme"/*.yaml "$stage/lingding/$theme/"
done

rm -f "$out"
(
  cd "$stage"
  zip -qr "$out" lingding
)
