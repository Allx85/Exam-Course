#!/bin/bash

qm create 227 \
--name SRV01 \
--ide2 local-lvm:cloudinit \
--scsi0 local-lvm:0,import-from=/var/lib/vz/template/iso/XXXXXXXX \
--bios seabios \
--cores 2 \
--cpu host \
--ipconfig ip=10.6.67.227/24,gw=10.6.67.1/24 \
--memory 2048 \
--citype nocloud \
--ciuser admin \
--cipassword Linux4Ever \


# --ha-managed 0