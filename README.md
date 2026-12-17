# homelab-ansible

### Table of Contents
- [VM Inventory Playbook](#vm-inventory-playbook)

### VM Inventory Playbook
This playbook generates Inventory of Proxmox VMs IPs, VLANs etc., and pushes it to homelab-networking repo.
Proxmox user -> `ansible@pve!inventory`
If VM doesn't use cloud-init, add it manually into playbook to `vars.manual_ips`.

Usage:
```bash
source .env
ansible-playbook playbooks/docs/update-vm-inventory.yaml

#test only
ansible-playbook playbooks/docs/update-vm-inventory.yaml --check --diff
# + uncomment tasks.[0].checkmode
```