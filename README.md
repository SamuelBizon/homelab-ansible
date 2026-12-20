# homelab-ansible

### Table of Contents
- [VM Inventory Playbook](#vm-inventory-playbook)
- [Baseline Config Playbook](#baseline-config-playbook)
- [k8s Config Playbook](#k8s-config-playbook)

## VM Inventory Playbook
- This playbook generates Inventory of Proxmox VMs IPs, VLANs etc., and pushes it to homelab-networking repo.
- Proxmox user -> `ansible@pve!inventory`
- If VM doesn't use cloud-init, add it manually into playbook to `vars.manual_ips`.

**Usage:**
```bash
source .env
ansible-playbook --inventory inventory/homelab.proxmox.yaml playbooks/docs/update-vm-inventory.yaml

#test only
ansible-playbook --inventory inventory/homelab.proxmox.yaml playbooks/docs/update-vm-inventory.yaml --check --diff
# + uncomment tasks.[0].checkmode
```



## Baseline Config Playbook
- This playbook configures the default configurations accross all VMs.

**Usage:**
```bash
source .env

#test commands
ansible-inventory --graph
ansible all --module-name ping
ansible-playbook playbooks/baseline/baseline.yaml --syntax-check

#apply
ansible-playbook playbooks/baseline/baseline.yaml #runs all tasks
ansible-playbook playbooks/baseline/baseline.yaml --tags node_exporter #run only certain tasks
ansible-playbook playbooks/baseline/baseline.yaml --limit sb-dc2-k8s-m1 #limit to certain host
#after applying -> add host to prometheus node_exporter targets
```

## k8s Config Playbook
- This playbook prepares the vm/node for joining a kubernetes cluster.


```bash
source .env

ansible-playbook playbooks/k8s/prepare-node.yaml --limit sb-dc2-k8s-m1
```