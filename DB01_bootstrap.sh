#!/bin/bash

#wget -P /var/lib/vz/template/iso https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/cloud/alpine-3.24.4-x86_64-cloudinit-r0.qcow2

VMID=9001
qm create $VMID \
	--name DB01 \
	--memory 4096 \
	--cores 2 \
	--sockets 1 \
	--cpu host \
	--ostype l26 \
	--net0 virtio=BC:22:04:12:02:21,bridge=vmbr0 \
	--scsihw virtio-scsi-pci \
	--vga std \

qm set $VMID --scsi0 pvepool:0,import-from=/var/lib/vz/template/iso/alpine-3.24.4-x86_64-cloudinit-r0.qcow2

qm set $VMID --ide2 pvepool:cloudinit

qm set $VMID --boot order=scsi0

qm template $VMID

qm clone $VMID 300 --name Ubuntulol

