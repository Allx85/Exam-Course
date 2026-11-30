#!/bin/bash

qm create 227 \
--name SRV01 \
--ide2 local-lvm:cloudinit \
--scsi0 local-lvm:20,import-from=/var/lib/vz/template/iso/alpine-3.24.4-x86_64-cloudinit-r0.qcow2 \
--bios seabios \
--cores 2 \
--cpu host \
--memory 2048 \
--start





# --ipconfig ip=10.6.67.227/24,gw=10.6.67.1/24 \
# --citype nocloud \
# --ciuser admin \
# --cipassword Linux4Ever \
# --ha-managed 0