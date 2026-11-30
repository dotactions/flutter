#!/usr/bin/env bash
# Toolchain and headers for `flutter build linux` and for native-asset build hooks,
# which also run during `flutter test`.
set -euo pipefail

sudo apt-get update -qq
sudo apt-get install -y -qq \
  clang cmake ninja-build pkg-config \
  libgtk-3-dev libx11-dev libxi-dev libblkid-dev liblzma-dev libglib2.0-dev
