#!/bin/bash
IMGURL=https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/cloud/alpine-3.24.4-x86_64-cloudinit-r0.qcow2
IMG="$IMGPATH/$(basename "$IMGURL")"
SNIPPETS="/var/lib/vz/snippets"

VMNAME="WEB01"
VMID="205"
STORAGE="pvepool"
YAMLNAME="alpine-web01.yaml"

if [[ ! -f $IMG ]]; then
echo "Image is missing, dowloading..."
wget -O "$IMG" "$IMGURL"
fi
# Check if local content folders is created and skip this step if they are
if ! pvesm status --content snippets | grep -q '^local '; then
  pvesm set local --content iso,vztmpl,backup,snippets
fi

mkdir -p "$SNIPPETS"
cp alpine-web01.yaml "$SNIPPETS"

qm create $VMID \
  --name $VMNAME \
  --memory 2048 \
  --cores 2 \
  --cpu host \
  --net0 virtio,bridge=vmbr0 \
  --scsihw virtio-scsi-pci \
  --ide0 local:iso/alpine.iso,media=cdrom \
  --scsi0 pvepool:20 \
  --ide2 pvepool:cloudinit \
  --boot order=ide0 \
  --serial0 socket \
  --vga serial0 \
  --agent enabled=1

qm importdisk $VMID "$IMG" "$STORAGE"
qm set $VMID --scsi0 "$STORAGE:vm-$VMID-disk-0"
qm resize $VMID scsi0 20G
qm set $VMID --ide2 "$STORAGE:cloudinit"
qm set $VMID --boot order=scsi0

qm set $VMID \
  --cicustom "user=local:snippets/$YAMLNAME" \
  --ipconfig0 ip=10.6.67.226/24,gw=10.6.67.1 \
  --nameserver 10.6.67.2

qm start $VMID