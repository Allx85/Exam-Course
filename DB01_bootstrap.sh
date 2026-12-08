#!/bin/bash
DIR="$(dirname "$(readlink -f "$0")")"
"$DIR/template.sh"

# copy yaml to snippets
cp "$DIR/alpine-db01.yaml" /mnt/pve/snippetslagring/snippets/

#TEMPLATE
TEMPLATE=9000

#VM information
VMID=300
VMNAME="DB01"
VMDISK="20G"

#Network settings
NETWORK="virtio=BC:22:04:12:02:21,bridge=vmbr0"
VMIP=10.6.67.228/24

#Cloud-init configuration
CLOUDINIT="snippetslagring:snippets/alpine-db01.yaml"


#Clone the template
qm clone $TEMPLATE $VMID --name $VMNAME --full 1

#Resize VM disk
qm resize $VMID scsi0 $VMDISK

#Configure network interface
qm set $VMID --net0 "$NETWORK"

#Apply Cloud-init configuration
qm set $VMID --cicustom "user=$CLOUDINIT"

#Set static IP and gateway
qm set $VMID --ipconfig0 ip=$VMIP,gw=10.6.67.1

#Add VM to High Availability
ha-manager add vm:${VMID} --state started --max_restart 2 --max_relocate 1




