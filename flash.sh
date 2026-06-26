#!/usr/bin/env bash
set -e

KB="boardsource/unicorne"
KM="mymap"
REPO="$(cd "$(dirname "$0")" && pwd)/boardsource_unicorne"
QMK="$HOME/qmk_firmware/keyboards/${KB}"
UF2="$HOME/qmk_firmware/${KB//\//_}_${KM}.uf2"

sudo -v

echo "Copying latest files..."
cp "$REPO/config.h" "$REPO/keyboard.json" "$QMK/"
mkdir -p "$QMK/keymaps/$KM"
cp "$REPO/keymap.c" "$QMK/keymaps/$KM/"
rm -f "$QMK/keymaps/$KM/config.h"

qmk compile -kb "$KB" -km "$KM"

wait_for_device() {
    echo "Waiting for RPI-RP2..." >&2
    until lsblk -o LABEL | grep -q "RPI-RP2"; do
        sleep 0.3
    done
    sleep 1
    lsblk -rn -o NAME,LABEL | awk '$2=="RPI-RP2"{print "/dev/"$1}'
}

wait_for_disconnect() {
    until ! lsblk -o LABEL | grep -q "RPI-RP2"; do sleep 0.3; done
}

TMPDIR=$(mktemp -d)
trap "rmdir '$TMPDIR' 2>/dev/null" EXIT

for HALF in "first" "second"; do
    echo ""
    echo "Put the $HALF half into bootloader mode (hold BOOT while plugging in USB)..."
    DEV=$(wait_for_device)
    echo "Found $DEV, flashing..."
    sudo mount -o uid="$(id -u)",gid="$(id -g)" "$DEV" "$TMPDIR"
    cp "$UF2" "$TMPDIR/"
    sync
    sudo umount "$TMPDIR"
    echo "Flashed. Waiting for it to disconnect..."
    wait_for_disconnect
done

echo ""
echo "Both halves flashed!"
