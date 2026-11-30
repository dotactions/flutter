#!/usr/bin/env bash
# Installs the whitespace-separated apt packages in LINUX_PACKAGES.
# Names come from consumer input and run under sudo, so each one must be a plain Debian
# package name: this blocks apt options (-o...), local .deb paths and shell metacharacters.
set -euo pipefail

read -r -d '' -a pkgs <<< "${LINUX_PACKAGES:-}" || true
if [ "${#pkgs[@]}" -eq 0 ]; then exit 0; fi

for pkg in "${pkgs[@]}"; do
  if ! [[ "$pkg" =~ ^[a-z0-9][a-z0-9.+-]*$ ]]; then
    echo "::error::invalid apt package name '$pkg': use plain Debian package names (a-z, 0-9, '.', '+', '-')"
    exit 1
  fi
done

sudo apt-get update -qq
sudo apt-get install -y -qq -- "${pkgs[@]}"
