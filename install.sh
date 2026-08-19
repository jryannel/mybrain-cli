#!/usr/bin/env bash
# Installs the mybrain CLI for the current platform.
#
#   curl -fsSL https://raw.githubusercontent.com/jryannel/mybrain-cli/main/install.sh | sh
#
# MYBRAIN_VERSION picks a specific release (e.g. v0.2.0) instead of the
# latest one; MYBRAIN_INSTALL_DIR picks where the binary lands (defaults to
# ~/.local/bin).
set -euo pipefail

repo="jryannel/mybrain-cli"
bin_name="mybrain"
install_dir="${MYBRAIN_INSTALL_DIR:-$HOME/.local/bin}"
version="${MYBRAIN_VERSION:-latest}"

os=$(uname -s | tr '[:upper:]' '[:lower:]')
arch=$(uname -m)
case "$arch" in
  x86_64|amd64) arch="amd64" ;;
  arm64|aarch64) arch="arm64" ;;
  *)
    echo "Unsupported architecture: $arch — download a release manually from https://github.com/$repo/releases" >&2
    exit 1
    ;;
esac
case "$os" in
  darwin|linux) ;;
  *)
    echo "This script supports macOS and Linux. On Windows, download the .zip from https://github.com/$repo/releases" >&2
    exit 1
    ;;
esac

asset="mybrain_${os}_${arch}.tar.gz"
if [ "$version" = "latest" ]; then
  url="https://github.com/$repo/releases/latest/download/$asset"
else
  url="https://github.com/$repo/releases/download/$version/$asset"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

echo "Downloading $url"
curl -fsSL "$url" -o "$tmp/$asset"
tar -xzf "$tmp/$asset" -C "$tmp"

mkdir -p "$install_dir"
mv "$tmp/$bin_name" "$install_dir/$bin_name"
chmod +x "$install_dir/$bin_name"

echo "Installed to $install_dir/$bin_name"
"$install_dir/$bin_name" version

case ":$PATH:" in
  *":$install_dir:"*) ;;
  *) echo "Add it to your PATH: export PATH=\"$install_dir:\$PATH\"" ;;
esac
