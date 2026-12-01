#!/bin/bash

#wget -P /var/lib/vz/template/iso https://cloud-images.ubuntu.com/bionic/current/bionic-server-cloudimg-amd64.img


qm create 9001 \
	--name DB01 \
	--memory 4096 \
	--cores 2 \
	--sockets 1 \
	--cpu host \
	--ostype l26 \
	--net0 virtio=BC:22:04:12:02:21,bridge=vmbr0 \
	--scsihw virtio-scsi-pci \
	--vga serial0 \

qm set 9001 --scsi0 local-lvm:0,import-from=/var/lib/vz/template/iso/bionic-server-cloudimg-amd64.img

qm set 9001 --ide2 local-lvm:cloudinit

qm set 9001 --boot order=scsi0

