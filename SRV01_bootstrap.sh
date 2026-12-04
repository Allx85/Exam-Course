#!/bin/bash

# run template script
"./template.sh"

# copy yaml to snippets
cp ./alpine-srv01.yaml /mnt/pve/snippetslagring/snippets/

# qm create 200 \
# --name SRV01 \
# --scsihw virtio-scsi-pci \
# --ide2 pvepool:cloudinit \
# --scsi0 pvepool:0,import-from=/var/lib/vz/template/iso/alpine-3.24.4-x86_64-cloudinit-r0.qcow2 \
# --bios seabios \
# --cores 2 \
# --cpu host \
# --memory 2048 \
# --ostype l26 \
# --net0 virtio=BC:24:11:00:02:01,bridge=vmbr0 \
# --serial0 socket 

# clone vm from template, copy disks
qm clone 9000 200 --name "SRV01" --full 1

# resize disk
qm resize 200 scsi0 20G

# config vm specific settings
qm set 200 \
--cicustom "user=snippetslagring:snippets/alpine-srv01.yaml" \
--ipconfig0 ip=10.6.67.227/24,gw=10.6.67.1 \
--nameserver "10.6.67.2" \
--net0 virtio=BC:24:11:00:02:01,bridge=vmbr0

# add vm to HA cluster, keep in started state, don't allow infinite reties if dead
ha-manager add vm:200 --state started --max_restart 2 --max_relocate 1
