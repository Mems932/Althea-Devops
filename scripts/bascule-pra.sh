#!/bin/bash
# bascule-pra.sh : recreation de la production en region France South
set -e
cd "$(dirname "$0")/../infrastructure/environments/pra"

terraform init -input=false
terraform plan -input=false -out=tfplan-pra
terraform apply -input=false tfplan-pra

cd ../../../ansible
ansible-playbook -i inventory/azure_rm.yml playbooks/hardening.yml
ansible-playbook -i inventory/azure_rm.yml playbooks/deploy-apache.yml
ansible-playbook -i inventory/azure_rm.yml playbooks/wazuh-agent.yml
