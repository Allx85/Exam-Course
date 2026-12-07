#!/bin/bash
# Find this script's directory and run the shared VM template setup script.
DIR="$(dirname "$(readlink -f "$0")")"
"$DIR/template.sh"

# Define the Proxmox snippets storage and this VM's configuration.
SNIPPETS="/mnt/pve/snippetslagring/snippets/"

VMNAME="WEB01"
VMID="100"
NETWORK="virtio=BC:24:11:00:02:05,bridge=vmbr0"
YAMLNAME="alpine-web01.yaml"

# Copy the cloud-init configuration to the snippets storage.
cp "$(dirname "$0")/$YAMLNAME" "$SNIPPETS/"

# Create a full clone of the Alpine template with the selected VM ID and name.
qm clone 9000 $VMID --name "$VMNAME" --full 1

# Optionally configure SSH keys for the VM.
#qm set $VMID --sshkeys /root/.ssh/authorized_keys

# Increase the VM's primary disk size to 20 GB.
qm resize $VMID scsi0 20G

# Apply cloud-init, network, DNS, and serial console settings to the VM.
qm set $VMID \
  --cicustom "user=snippetslagring:snippets/$YAMLNAME" \
  --ipconfig0 ip=10.6.67.226/24,gw=10.6.67.1 \
  --nameserver "10.6.67.2 1.1.1.1" \
  --serial0 socket \
  --net0 "$NETWORK"

# Register the VM with high availability and set restart and relocation limits.
ha-manager add vm:${VMID} --state started --max_restart 2 --max_relocate 1
