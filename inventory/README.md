# Usage

This playbook generates Inventory of Proxmox VMs IPs, VLANs etc., and pushes it to homelab-networking repo.
If VM doesn't use cloud-init, add it manually into playbook to `vars.manual_ips`.

```bash
source inventory/.env
ansible-playbook -i inventory/homelab.proxmox.yaml inventory/update-vm-inventory.yaml

#test only
ansible-playbook -i inventory/homelab.proxmox.yaml inventory/update-vm-inventory.yaml --check --diff
# + uncomment tasks.[0].checkmode
```

### Proxmox
- User -> `ansible@pve!inventory`
