#!/bin/sh
# usage: tests/smoke.sh /path/to/ventoy-vhdiso
set -eu
BIN=$1
TMP=$(mktemp -d)
mkdir -p "$TMP/t/boot" "$TMP/t/efi/microsoft/boot"
python3 - "$TMP/t" <<'PY'
import sys
base = sys.argv[1]
for rel, n in [('BOOTMGR',367472),('boot/etfsboot.com',4096),('efi.img',1179648),('efi/microsoft/boot/bcd',32768)]:
    open(base+'/'+rel,'wb').write(b'A'*n)
PY
"$BIN" verify-template "$TMP/t"
"$BIN" build "$TMP/t" -o "$TMP/ventoy_vhdboot.img"
"$BIN" inspect "$TMP/ventoy_vhdboot.img" | grep -q 'UEFI entry'
echo SMOKE-OK
