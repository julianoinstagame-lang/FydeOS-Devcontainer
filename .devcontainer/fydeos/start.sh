#!/usr/bin/env bash
set -e

mkdir -p /workspaces/fydeos-vm && cd /workspaces/fydeos-vm

if ! ls FydeOS-*.vmdk >/dev/null 2>&1; then
  wget --user-agent="Mozilla/5.0" -O fydeos.ova "https://fydeos.io"
  tar -xf fydeos.ova
  rm -f fydeos.ova *.ovf *.mf
fi

VMDK_FILE=$(ls FydeOS-*.vmdk | head -n 1)

pkill -f websockify || true
pkill -f qemu-system-x86_64 || true

websockify -D --web=/usr/share/novnc/ 8080 localhost:5900

nohup qemu-system-x86_64 \
  -enable-kvm \
  -m 4096 \
  -smp 2 \
  -cpu host \
  -bios /usr/share/ovmf/OVMF.fd \
  -drive file="$VMDK_FILE",format=vmdk,if=virtio \
  -vga virtio -display vnc=:0 \
  -device qemu-xhci -device usb-tablet \
  -netdev user,id=net0 -device virtio-net-pci,netdev=net0 \
  > /workspaces/fydeos-vm/qemu.log 2>&1 &
