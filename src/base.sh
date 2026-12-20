#!/bin/bash
set -euo pipefail
root=/ram
k=$(ls /payload/lib/modules)
mkdir -p /iso/boot/grub "$root"/{bin,dev,etc/ssl/certs,sys,proc,run,tmp,media,lib/modules,lib64,usr/lib,usr/share/misc}
cd "$root"
ln -sfn bin sbin
ln -sfn ../bin usr/bin
ln -sfn ../bin usr/sbin
cp /payload/boot/vmlinuz-* /iso/boot/linux
cp /bin/busybox bin/
for t in sh cat mount umount sleep grep mkdir ln udhcpc ip route ifconfig stty poweroff reboot setsid cttyhack; do ln -sf busybox bin/$t; done
for t in python3.13 kmod blkid blockdev lsblk lspci smartctl efibootmgr mtools ntfsls; do cp -L "$(command -v "$t")" bin/; done
ln -sf mtools bin/mdir
ln -sf kmod bin/modprobe
ln -sf python3.13 bin/python3
cp -L /usr/share/misc/pci.ids usr/share/misc/
cp /etc/ssl/certs/ca-certificates.crt etc/ssl/certs/
cp -a /usr/lib/python3.13 usr/lib/
find usr/lib -name __pycache__ -type d -prune -exec rm -rf {} +
ln -sfn ../usr/lib/python3.13 lib/python3.13
cp /work/llama-simple /work/portable bin/
mkdir -p usr/lib/x86_64-linux-gnu/gconv
cp /usr/lib/x86_64-linux-gnu/gconv/{IBM850.so,IBM437.so,gconv-modules.cache} usr/lib/x86_64-linux-gnu/gconv/
# Keep shared objects used by our commands and Python extensions.
(ldd bin/{python3.13,kmod,blkid,blockdev,lsblk,lspci,smartctl,efibootmgr,mtools,ntfsls,llama-simple} usr/lib/python3.13/lib-dynload/*.so | awk '/=> \//{print $3} /^\s*\/lib64/{print $1}' |sort -u) >/tmp/libs
for f in $(cat /tmp/libs) /lib64/ld-linux-x86-64.so.2; do mkdir -p ".$(dirname "$f")"; cp -L "$f" ".$f"; done
mkdir -p lib/modules/$k
cp /payload/lib/modules/$k/modules.{builtin,builtin.modinfo,order} lib/modules/$k/
for t in $(cat /work/src/modules); do
  modprobe -d /payload -S "$k" --show-depends "$t" || echo "missing $t" >&2
done | awk '/^insmod/{print $2}' |sort -u >/tmp/dep
while read -r file; do dst=".${file#/payload}"; mkdir -p "$(dirname "$dst")"; cp "$file" "$dst"; done </tmp/dep
depmod -b "$root" "$k"
echo 'hosts: files dns' >etc/nsswitch.conf
echo '127.0.0.1 localhost' >etc/hosts
echo 'root:x:0:0:root:/:/bin/sh' >etc/passwd
echo 'nobody:x:65534:65534:nobody:/tmp:/bin/false' >>etc/passwd
chmod 1777 tmp
chroot . /bin/python3 -B -c 'import ssl,urllib.request,subprocess,json,hashlib; print(ssl.OPENSSL_VERSION)'
du -sh .
