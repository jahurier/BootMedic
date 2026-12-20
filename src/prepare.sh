set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends grub-pc-bin grub-efi-amd64-bin grub-common xorriso mtools dosfstools cpio zstd busybox-static kmod util-linux fdisk pciutils smartmontools python3 ca-certificates libstdc++6 efibootmgr mtools ntfs-3g
cd /tmp
k=$(apt-cache depends linux-image-amd64 | awk '/Depends: linux-image-[0-9]/{print $2;exit}')
echo "Fetching $k"
apt-get download "$k"
dpkg-deb -x linux-image-*.deb /payload
ls /payload/boot
test -e /payload/lib || ln -s usr/lib /payload/lib
depmod -b /payload $(ls /payload/lib/modules)
