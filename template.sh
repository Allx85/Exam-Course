#!/bin/bash
set -e
VMID=9000
SNIPPETS="/var/lib/vz/snippets"
IMGURL=https://dl-cdn.alpinelinux.org/alpine/v3.24/releases/cloud/alpine-3.24.4-x86_64-cloudinit-r0.qcow2
IMGPATH="/var/lib/vz/template/iso"
IMG="$IMGPATH/$(basename "$IMGURL")"

if [[ ! -f $IMG ]]; then
echo "Image is missing, dowloading..."
wget -O "$IMG" "$IMGURL"
fi

# Check if local content folders is created and skip this step if they are
if ! pvesm status --content snippets | grep -q '^local '; then
  pvesm set local --content iso,vztmpl,backup,snippets
fi

mkdir -p "$SNIPPETS"

if qm config "$VMID" &>/dev/null; then
echo "STATUS: VMID $VMID already exists!"
else
qm create $VMID \
	--memory 4096 \
	--cores 2 \
	--sockets 1 \
	--cpu host \
	--ostype l26 \
	--scsihw virtio-scsi-pci \
	--vga std \
	
fi




qm set $VMID --scsi0 pvepool:0,import-from=/var/lib/vz/template/iso/alpine-3.24.4-x86_64-cloudinit-r0.qcow2

qm set $VMID --ide2 pvepool:cloudinit
qm resize $VMID scsi0 20G

qm set $VMID --boot order=scsi0

qm template $VMID



