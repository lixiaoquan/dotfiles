#!/bin/bash

set -euo pipefail

# Install herdr
arch="$(uname -m)"
case "$arch" in
  x86_64|amd64)  pkg_name="herdr-linux-x86_64" ;;
  aarch64|arm64) pkg_name="herdr-linux-aarch64" ;;
  *)
    echo "Unsupported architecture: $arch" >&2
    exit 1
    ;;
esac

src="$HOME/packages/$pkg_name"
install_dir="$HOME/.local/bin"
dst="$install_dir/herdr"

if [ ! -f "$src" ]; then
  echo "Package not found: $src" >&2
  echo "Run install/download.sh first." >&2
  exit 1
fi

mkdir -p "$install_dir"
tmp_dst="$(mktemp "$install_dir/.herdr.XXXXXX")"
trap 'rm -f "$tmp_dst"' EXIT

cp "$src" "$tmp_dst"
chmod 755 "$tmp_dst"
mv -f "$tmp_dst" "$dst"

echo "herdr installed to $dst"
"$dst" --version
# Install herdr end
