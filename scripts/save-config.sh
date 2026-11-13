#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
. ./local.env
make -C "$BR_DIR" O="$PWD/out/br" savedefconfig BR2_DEFCONFIG="$PWD/configs/buildroot_defconfig"
# these two lines are injected by build-rootfs.sh at build time, not to be kept in the repo
sed -i -e '/ROOT_PASSWD/d' -e '/BR2_ROOTFS_OVERLAY/d' configs/buildroot_defconfig
