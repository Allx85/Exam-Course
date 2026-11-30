#!/bin/bash
IMGURL=https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/cloud/alpine-3.24.4-x86_64-cloudinit-r0.qcow2
IMGPATH="/var/lib/vz/template/iso"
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
cp "$(dirname "$0")/$YAMLNAME" "$SNIPPETS/"

qm create $VMID \
  --name $VMNAME \
  --memory 2048 \
  --cores 2 \
  --cpu host \
  --ostype l26 \
  --net0 virtio,bridge=vmbr0 \
  --scsihw virtio-scsi-pci \
  --serial0 socket \
  --vga std \
  --agent enabled=1

qm importdisk $VMID "$IMG" "$STORAGE"
qm set $VMID --scsi0 "$STORAGE:vm-$VMID-disk-0"
qm resize $VMID scsi0 20G
qm set $VMID --ide2 "$STORAGE:cloudinit"
qm set $VMID --boot order=scsi0
qm set $VMID --sshkeys /root/.ssh/authorized_keys

qm set $VMID \
  --cicustom "user=local:snippets/$YAMLNAME" \
  --ipconfig0 ip=10.6.67.226/24,gw=10.6.67.1 \
  --nameserver "10.6.67.2 1.1.1.1"

qm start $VMID