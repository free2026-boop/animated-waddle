#!/bin/sh

wget -O bios64.bin "https://github.com/BlankOn/ovmf-blobs/raw/master/bios64.bin"

sudo qemu-system-x86_64 -m 4G -smp 3 -cpu host -boot order=c -drive file=/mnt/d/Win10.iso,media=cdrom -drive file=Win10.qcow2,format=qcow2 -device usb-ehci,id=usb,bus=pci.0,addr=0x4 -device usb-tablet -vnc :0 -smp cores=4 -device e1000,netdev=n0 -netdev user,id=n0 -vga qxl -accel kvm -bios bios64.bin
