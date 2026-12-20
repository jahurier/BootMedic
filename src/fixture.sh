set -eu
cd /work
truncate -s 160M test.img
printf 'label: gpt\n,100M,U\n,,L\n'|sfdisk test.img
mkfs.fat -F 32 --offset=2048 test.img 102400
export MTOOLS_SKIP_CHECK=1
mmd -i test.img@@1048576 ::/EFI ::/EFI/Microsoft ::/EFI/Microsoft/Boot
mcopy -i test.img@@1048576 src/modules ::/EFI/Microsoft/Boot/BCD
mcopy -i test.img@@1048576 src/modules ::/EFI/Microsoft/Boot/bootmgfw.efi
