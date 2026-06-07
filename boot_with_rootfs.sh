#!/bin/bash
QEMU="/home/ferdi/workspace/git_repo/qemu/build/qemu-system-x86_64"
BIOS="-L /home/ferdi/workspace/git_repo/qemu/pc-bios"
KERNEL="/home/ferdi/workspace/git_repo/linux/arch/x86/boot/bzImage"
ROOTFS="/home/ferdi/workspace/testspace/rootfs.img"

$QEMU $BIOS \
    -kernel "$KERNEL" \
    -drive file="$ROOTFS",format=raw \
    -netdev user,id=net0 -device virtio-net,netdev=net0 \
    -nographic -no-reboot -enable-kvm \
    -append "console=ttyS0 root=/dev/sda rw ignore_loglevel" \
    -m "${MEM:-2G}" -smp "${SMP:-2}"
