#!/bin/bash
set -euo pipefail
cd /ram
test ! -e media/model.gguf
test ! -e tmp/test.img
cp /work/src/*LICENSE /iso/
cp /work/src/{init,medic.py,dhcp,modules} .
chmod 755 init dhcp
cp /work/src/grub.cfg /iso/boot/grub/
find . -print0 | cpio --null -o -H newc --quiet | zstd -q -T4 -3 -f -o /iso/boot/ram.zst
cd /iso
if [ "${1:-}" = "full" ]; then cp /work/model.gguf .; else rm -f model.gguf; fi
grub-mkrescue -o /work/BootMedic.iso /iso -- -volid BOOTMEDIC
