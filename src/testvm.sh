#!/bin/bash
set -eu
name=$1
shift
fw=()
if [[ $name = u* ]]; then
 cp /usr/share/OVMF/OVMF_VARS_4M.fd /tmp/$name.vars
 fw=(-drive if=pflash,format=raw,readonly=on,file=/usr/share/OVMF/OVMF_CODE_4M.fd -drive if=pflash,format=raw,file=/tmp/$name.vars)
fi
qemu-system-x86_64 -machine q35 -m 2500 -cpu max -smp 2 "${fw[@]}" -display none -monitor unix:/tmp/$name.mon,server,nowait -serial file:/tmp/$name.log -device qemu-xhci -drive if=none,id=rescue,file=/work/BootMedic.iso,format=raw,readonly=on -device usb-storage,drive=rescue,bootindex=1 -device usb-kbd -nic user,model=e1000 "$@"
