#!/bin/bash

#wget -P /var/lib/vz/template/iso https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/cloud/alpine-3.24.4-x86_64-cloudinit-r0.qcow2

# VMID=9001
# qm create $VMID \
# 	--name DB01 \
# 	--memory 4096 \
# 	--cores 2 \
# 	--sockets 1 \
# 	--cpu host \
# 	--ostype l26 \
# 	--net0 virtio=BC:22:04:12:02:21,bridge=vmbr0 \
# 	--scsihw virtio-scsi-pci \
# 	--vga std \

# qm set $VMID --scsi0 pvepool:0,import-from=/var/lib/vz/template/iso/alpine-3.24.4-x86_64-cloudinit-r0.qcow2

# qm set $VMID --ide2 pvepool:cloudinit

# qm set $VMID --boot order=scsi0

#qm template $VMID

# copy yaml to snippets
cp ./alpine-db01.yaml /var/lib/vz/snippets/

#TEMPLATE
TEMPLATE=9000

#VM information
VMID=300
VMNAME="DB01"

#Network
NETWORK="virtio=BC:22:04:12:02:21,bridge=vmbr0"

#Cloud-init
CLOUDINIT="/var/lib/vz/snippets/alpine-db01.yaml"



qm clone $TEMPLATE $VMID --name $VMNAME --full 1

qm set $VMID --net0 "$NETWORK"

qm set $VMID --cicustom "user=$CLOUDINIT"

qm set $VMID --ipconfig0 ip=10.6.67.228/24,gw=10.6.67.1

qm start $VMID




