#!/usr/bin/env bash
# shellcheck source=.tooling/tests/lib.sh
source "$(dirname "$0")/../.tooling/tests/lib.sh"
only_on linux

SCRIPT="$REPO_ROOT/setup/scripts/install-linux-packages.sh"
stub sudo

# install <name> <ok|FAIL> <LINUX_PACKAGES value>
install() {
  new_case
  run "$SCRIPT" LINUX_PACKAGES="$3"
  if [ "$2" = FAIL ]; then expect_fail "$1" "invalid apt package name"; else expect_ok "$1"; fi
}

install "empty" ok ""
expect "empty skips apt" "" "$(stub_log)"
install "whitespace only" ok $' \n\t'
expect "whitespace only skips apt" "" "$(stub_log)"

install "multiple names" ok $'  libgtk-3-dev\n  libx11-dev\tlibglib2.0-dev g++ '
expect "installs every name after --" \
  $'sudo apt-get update -qq\nsudo apt-get install -y -qq -- libgtk-3-dev libx11-dev libglib2.0-dev g++' \
  "$(stub_log)"

for bad in "-oDebug::pkgProblemResolver=1" "foo;bar" "\$(id)" "Foo" "../x.deb" "pkg=1.0"; do
  install "rejects '$bad'" FAIL "ok-pkg $bad"
  expect "rejects '$bad' before apt runs" "" "$(stub_log)"
done

finish
