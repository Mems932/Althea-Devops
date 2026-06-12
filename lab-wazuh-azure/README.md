# Déploiement Wazuh sur Azure (Suisse) — lab simple

Deux VMs Ubuntu 22.04 en région **Switzerland North** :
- `wazuh-lab-manager` : Wazuh Manager tout-en-un (manager + indexer + dashboard)
- `wazuh-lab-agent` : une VM avec l'agent Wazuh qui remonte ses journaux au Manager

## Prérequis
- Azure CLI, Terraform et Ansible installés
- Une clé SSH (`~/.ssh/id_rsa` et `~/.ssh/id_rsa.pub`). Sinon : `ssh-keygen -t rsa -b 4096`

## 1. Provisionner les VMs (Terraform)
```bash
az login
cd terraform
cp terraform.tfvars.example terraform.tfvars   # puis mettez votre IP publique (format 1.2.3.4/32)
terraform init
terraform apply
```
Notez les sorties : `manager_public_ip`, `manager_private_ip`, `agent_public_ip`.

## 2. Déployer Wazuh (Ansible)
Ouvrez `ansible/inventory.ini` et remplacez :
- `MANAGER_PUBLIC_IP` par `manager_public_ip`
- `AGENT_PUBLIC_IP` par `agent_public_ip`
- `MANAGER_PRIVATE_IP` par `manager_private_ip`

Puis :
```bash
cd ../ansible
ansible-playbook -i inventory.ini wazuh.yml
```
Le playbook installe le Manager, affiche le mot de passe `admin`, puis installe l'agent.

## 3. Accéder au dashboard
Ouvrez `https://MANAGER_PUBLIC_IP` dans le navigateur (certificat auto-signé, acceptez l'avertissement).
Identifiant `admin`, mot de passe affiché à la fin de l'étape 1 du playbook.
Vous devez voir l'agent connecté dans la liste des agents.

## 4. Tout supprimer
```bash
cd terraform
terraform destroy
```

## Notes
- Le Manager tout-en-un demande de la mémoire : la taille `Standard_B2ms` (8 Go) est un minimum confortable.
- La version de Wazuh est `4.9`. Pour une autre version, changez l'URL dans `ansible/wazuh.yml` et le dépôt apt.
- Ce lab ouvre SSH et le dashboard uniquement depuis votre IP. C'est volontairement minimal.
