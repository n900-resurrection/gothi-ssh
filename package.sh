#!/bin/bash
# Package the module as a .deb for Maemo 5: make -C apps/gothi-ssh deb
# Output: /project/build/deb/gothi-ssh_<VERSION>-<REV>_armel.deb
set -euo pipefail
PROJ=/project
. "$PROJ/scripts/debpack.sh"

PKG=gothi-ssh
VERSION="${VERSION:-0.1.0}"
OUT="$PROJ/build/out/gothi-ssh-$VERSION"
STAGE="$PROJ/build/deb/stage-$PKG"
HERE="$PROJ/apps/gothi-ssh"
[ -f "$OUT/module/module.json" ] || { echo "Missing build output in $OUT, run build.sh first (make build)"; exit 1; }

rm -rf "$STAGE"
mkdir -p "$STAGE/opt/gothi/modules"
cp -r "$OUT/module" "$STAGE/opt/gothi/modules/ssh"
DEBPACK_ICON="$PROJ/icons/packages/openssh.png"

SECTION=user/utilities
DEPENDS="gothi (>= 0.5.1), openssh-server"
DISPLAY_NAME="gothi: SSH switch"
SHORT_DESC="Module for gothi: switch the SSH server on and off"
LONG_DESC="Adds the entry SSH server to the menu Modules of gothi (restart gothi after the installation): the screen shows whether the SSH server of the system (port 22) runs, OK starts or stops it, and the addresses to connect to are shown while it runs.
Switch it off on a public network: a stopped server accepts no new connections (a session that is open stays). It starts again at the next boot, as the system decides. It controls the server through sudo gainroot, the way every Maemo application gets root.
Upstream: https://github.com/n900-resurrection/nokia-n900-apps"
debpack_build
