#!/bin/bash
set -eu

case "$(uname -s)-$(uname -m)" in
  Linux-x86_64|Linux-amd64)
    arch=amd64
    sha256=b3b9b918166ea2b5eb6e4565bf0cf1b6d00499be3cf9d020a924c981d38d734c
    ;;
  Linux-aarch64|Linux-arm64)
    arch=arm64
    sha256=922e2920ea5db10227d6cd2da04b52fbab369e1dbd792cb5d4df35065f7c8bcc
    ;;
  *) echo "Unsupported platform: $(uname -sm)" >&2; exit 1 ;;
esac

cd "$HOME/packages"
archive="skillshare_0.38.6_linux_${arch}.tar.gz"
printf '%s  %s\n' "$sha256" "$archive" | sha256sum -c -

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT
tar -xzf "$archive" -C "$tmpdir" skillshare
install -Dm755 "$tmpdir/skillshare" "$HOME/.local/bin/skillshare"
