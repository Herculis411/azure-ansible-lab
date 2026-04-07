# Azure Ansible Lab

4 Azure Ubuntu VMs provisioned with Terraform and managed
with Ansible ad-hoc commands.

## Architecture

| VM | Role | Subnet |
|---|---|---|
| ansible-vm-web1 | Web tier | Public |
| ansible-vm-web2 | Web tier | Public |
| ansible-vm-app1 | App tier | Private |
| ansible-vm-db1  | DB tier  | Private |

## Infrastructure (Terraform)

- Resource Group: rg-ansible-lab (Canada Central)
- VNet: 10.0.0.0/16 — Subnet: 10.0.1.0/24
- NSG: ports 22 and 80 inbound
- VM size: Standard_B2s — Ubuntu 22.04 LTS
- SSH: RSA 4096 key via admin_ssh_key block

## Ad-Hoc Commands Demonstrated

```bash
ansible all -i inventory.ini -m ping
ansible all -i inventory.ini -m command -a "whoami"
ansible all -i inventory.ini -m command -a "uptime"
ansible web -i inventory.ini -m apt -a "name=nginx state=present" --become
ansible web -i inventory.ini -m service -a "name=nginx state=started enabled=yes" --become
ansible all -i inventory.ini -m apt -a "name=htop state=present" --become
ansible db  -i inventory.ini -m command -a "df -h"
ansible all -i inventory.ini -m command -a "free -m"
```

## Setup

```bash
# Provision infrastructure
cd terraform/
terraform init && terraform apply

# Copy IPs to inventory.ini
# Run Ansible ad-hoc commands
ansible all -i inventory.ini -m ping
```
