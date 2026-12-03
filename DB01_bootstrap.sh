#!/bin/bash
DIR="$(dirname "$(readlink -f "$0")")"
"$DIR/template.sh"

# copy yaml to snippets
cp ./alpine-db01.yaml /mnt/pve/snippetslagring/snippets/

#TEMPLATE
TEMPLATE=9000

#VM information
VMID=301
VMNAME="DB01"

#Network
NETWORK="virtio=BC:22:04:12:02:21,bridge=vmbr0"

#Cloud-init
CLOUDINIT="snippetslagring:snippets/alpine-db01.yaml"



qm clone $TEMPLATE $VMID --name $VMNAME --full 1

qm resize $VMID scsi0 20G

qm set $VMID --net0 "$NETWORK"

qm set $VMID --cicustom "user=$CLOUDINIT"

qm set $VMID --ipconfig0 ip=10.6.67.228/24,gw=10.6.67.1

ha-manager add vm:${VMID} --state started --max_restart 2 --max_relocate 1




