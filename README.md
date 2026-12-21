# homelab-ansible

### Table of Contents
- [VM Inventory Playbook](#vm-inventory-playbook)
- [Baseline Playbook](#baseline-playbook)
- [K8s Playbooks](#k8s-playbooks)
    - [prepare-k8s-nodes](#prepare-k8s-nodes)
    - [loadbalancer](#loadbalancer)

## VM Inventory Playbook
- This playbook generates Inventory of Proxmox VMs IPs, VLANs etc., and pushes it to homelab-networking repo.
- Proxmox user -> `ansible@pve!inventory`
- If VM doesn't use cloud-init, add it manually into playbook to `vars.manual_ips`.

Usage:
```bash
source .env
ansible-playbook --inventory inventory/homelab.proxmox.yaml playbooks/docs/update-vm-inventory.yaml

#test only
ansible-playbook --inventory inventory/homelab.proxmox.yaml playbooks/docs/update-vm-inventory.yaml --check --diff
# + uncomment tasks.[0].checkmode
```

# Baseline Playbook
This playbook configures the default configurations accross all VMs.

Usage:
```bash
source .env
#test commands
ansible-inventory --graph
ansible all --module-name ping
ansible-playbook playbooks/baseline/baseline.yaml --syntax-check
#apply
ansible-playbook playbooks/baseline/baseline.yaml
ansible-playbook playbooks/baseline/baseline.yaml --tags node_exporter #run only certain tasks
ansible-playbook playbooks/baseline/baseline.yaml --limit k8s-lb #limit to certain host
#after applying -> add host to prometheus node_exporter targets
```

# K8s Playbooks

### prepare-k8s-nodes:
This playbook prepares the vm/node for joining a kubernetes cluster.

usage:
```bash
source .env
ansible-playbook playbooks/k8s/prepare-k8s-node.yaml
```

### loadbalancer:
This playbook manages LB nodes for k8s.

usage:
```bash
source .env
ansible-playbook playbooks/k8s/loadbalancer.yaml
```