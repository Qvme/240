#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
. ./local.env
: "${ROOT_PASSWORD:?set ROOT_PASSWORD in local.env}"
: "${WIFI_SSID:?set WIFI_SSID in local.env}"
: "${WIFI_PSK:?set WIFI_PSK in local.env}"
: "${BR_DIR:?set BR_DIR in local.env (path to the Buildroot source tree)}"
[ -d "$BR_DIR" ] || { echo "BR_DIR not found: $BR_DIR" >&2; exit 1; }
O="$PWD/out/br"
mkdir -p "$O" out/boot
cp configs/buildroot_defconfig out/buildroot_defconfig.tmp
AIC="$PWD/src/aic8800/src/SDIO/driver_fw/driver/aic8800"
rm -rf out/overlay
mkdir -p out/overlay/usr/lib/aic8800 out/overlay/lib/firmware/aic8800D80 out/overlay/etc
cp "$AIC"/aic8800_bsp/aic8800_bsp.ko "$AIC"/aic8800_fdrv/aic8800_fdrv.ko out/overlay/usr/lib/aic8800/
cp "$AIC"/../../fw/aic8800D80/* out/overlay/lib/firmware/aic8800D80/
printf 'network={\n    ssid="%s"\n    psk="%s"\n}\n' "$WIFI_SSID" "$WIFI_PSK" > out/overlay/etc/wpa.conf
echo "BR2_ROOTFS_OVERLAY=\"$PWD/overlay $PWD/out/overlay\"" >> out/buildroot_defconfig.tmp
echo "BR2_TARGET_GENERIC_ROOT_PASSWD=\"$ROOT_PASSWORD\"" >> out/buildroot_defconfig.tmp
make -C "$BR_DIR" O="$O" BR2_DEFCONFIG="$PWD/out/buildroot_defconfig.tmp" defconfig
make -C "$BR_DIR" O="$O" -j"$(nproc)"
cp "$O/images/rootfs.cpio.gz" out/boot/

cp "$O/images/rootfs.tar" out/boot/
