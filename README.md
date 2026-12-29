# ventoy-vhdiso (Blood edition)

Build `ventoy_vhdboot.img`, the ISO template Ventoy uses to boot a
Windows **VHD/VHDX** file.

This re-implements upstream `mkvhdboot.sh` with a built-in
ISO 9660 + El Torito writer instead of `mkisofs`, producing a
BIOS+UEFI bootable image (BIOS: `boot/etfsboot.com` no-emulation,
UEFI: `efi.img`).

This is the **Blood edition**; a functionally identical
rust edition lives in
[ventoy-vhdiso-rust](https://github.com/owlsfiles-ai/ventoy-vhdiso-rust).
Upstream project: https://github.com/ventoy/vhdiso

## Usage

```sh
ventoy-vhdiso verify-template vhdiso/
ventoy-vhdiso build vhdiso/ -o ventoy_vhdboot.img
ventoy-vhdiso inspect ventoy_vhdboot.img
```

## Notes and honest limits

- **Template files are not bundled.** `BOOTMGR`, `BCD`,
  `etfsboot.com` and `efi.img` originate from a Windows ISO and are
  not open source, so this repository ships only the builder. Supply
  a template directory extracted from the upstream `ventoy_vhdboot`
  release or your own Windows media containing `BOOTMGR`,
  `boot/etfsboot.com`, `efi.img`, `efi/microsoft/boot/bcd`.
  `boot/bcd` is copied from `efi/microsoft/boot/bcd` when missing,
  like upstream's hard link.
- ISO names are plain ISO 9660 (upper-case, `;1` suffix, ≤31 chars),
  no Rock Ridge/Joliet — the classic Windows-install-ISO layout that
  BOOTMGR and UEFI firmware read. Long lower-case names are not
  preserved. Files must be < 4 GiB (single extent).
- Bootability was verified structurally (PVD, both path tables,
  El Torito catalog checksums, boot entries pointing at the right
  extents), not by booting real Windows media.

Upstream issues found during this rewrite were reported at https://github.com/ventoy/vhdiso/issues/18

## Build

```sh
blood test .
blood check .
blood build . -o ventoy-vhdiso
./ventoy-vhdiso --help
```
Requires the Blood toolchain (`blood` on PATH). No external packages.

## Licence

GPL-3.0-or-later. Adapted from the upstream Ventoy project named
above (GPL-3.0 where upstream states one); not affiliated with or
endorsed by the Ventoy project. Windows-derived template binaries,
where relevant, are not included and remain their owners' property.
