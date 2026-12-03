#!/bin/bash
DIR="$(dirname "$(readlink -f "$0")")"
"$DIR/template.sh"


SNIPPETS="/mnt/pve/snippetslagring/snippets/"

VMNAME="WEB01"
VMID="205"
NETWORK="virtio=BC:24:11:00:02:05,bridge=vmbr0"
YAMLNAME="alpine-web01.yaml"


cp "$(dirname "$0")/$YAMLNAME" "$SNIPPETS/"

qm clone 9000 $VMID --name "$VMNAME" --full 1
qm set $VMID --net0 "$NETWORK"
#qm set $VMID --sshkeys /root/.ssh/authorized_keys
qm set $VMID --serial0 socket

qm resize $VMID scsi0 20G

qm set $VMID \
  --cicustom "user=snippetslagring:snippets/$YAMLNAME" \
  --ipconfig0 ip=10.6.67.226/24,gw=10.6.67.1 \
  --nameserver "10.6.67.2 1.1.1.1"

ha-manager add vm:${VMID} --state started --max_restart 2 --max_relocate 1