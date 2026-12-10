#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

echo "=== FeatherOS ISO Builder (Debian Bookworm - Low RAM & Storage Optimized) ==="
apt-get update
apt-get install -y \
  live-build \
  debootstrap \
  squashfs-tools \
  xorriso \
  isolinux \
  syslinux-common \
  grub-pc-bin \
  grub-efi-amd64-bin \
  mtools \
  dosfstools \
  ca-certificates \
  cpio \
  xz-utils \
  zstd \
  rsync \
  wget \
  kmod \
  procps

chmod +x config/hooks/live/*.hook.chroot || true
chmod +x config/includes.chroot/usr/local/bin/* || true

lb clean --purge || true

lb config \
  --distribution bookworm \
  --architectures amd64 \
  --binary-images iso-hybrid \
  --archive-areas "main contrib non-free non-free-firmware" \
  --apt-recommends false \
  --iso-application "FeatherOS" \
  --iso-publisher "FeatherOS Project" \
  --iso-volume "FEATHEROS_1_0" \
  --bootappend-live "boot=live components quiet splash hostname=featheros username=feather" \
  --memtest none

lb build

if [ -f live-image-amd64.hybrid.iso ]; then
  mv live-image-amd64.hybrid.iso FeatherOS-1.0-amd64.iso
  echo "=== Build complete: FeatherOS-1.0-amd64.iso ==="
  ls -lh FeatherOS-1.0-amd64.iso
else
  echo "ERROR: ISO image was not generated."
  exit 1
fi
