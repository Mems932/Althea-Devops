# Althea Systems, domaine DevOps & Gouvernance

Code d'infrastructure et d'automatisation du domaine DevOps du projet de modernisation du système d'information d'Althea Systems (Bachelor CPI Systèmes Réseaux & Cloud, 2025/2026).

Ce dépôt accompagne le Dossier d'Architecture Technique du lot DevOps & Gouvernance. Il regroupe le provisionnement Terraform, la configuration Ansible, le pipeline CI/CD GitLab et le script de bascule pour la reprise d'activité.

## Périmètre

- Forge et CI/CD : GitLab CE, pipeline en huit étapes.
- Infrastructure as Code : Terraform pour le provisionnement Azure, Ansible pour la configuration.
- Production : deux serveurs Apache derrière Azure Application Gateway WAF v2.
- Supervision : agent Wazuh, surveillance d'intégrité des fichiers et collecte des journaux Apache.

## Structure

```
althea-devops/
  infrastructure/            Terraform
    backend.tf               etat distant (Azure Blob)
    providers.tf             provider Azure
    variables.tf
    environments/
      prod/                  production, France Central
      pra/                   reprise d'activite, France South
    modules/
      network/               raccordement au reseau du lot Infrastructure
      apache-vm/             serveurs App 1 et App 2
      application-gateway/   repartiteur WAF v2
  ansible/                   configuration
    playbooks/
      hardening.yml          durcissement
      deploy-apache.yml      installation et deploiement du site
      wazuh-agent.yml        installation de l'agent Wazuh
    templates/
      ossec.conf.j2          configuration de l'agent (FIM et journaux)
    inventory/               inventaire dynamique Azure
  .gitlab-ci.yml             pipeline CI/CD en huit etapes
  scripts/
    bascule-pra.sh           recreation de la production en France South
  lab-wazuh-azure/           lab de demonstration deploye reellement
    terraform/               2 VMs Azure (Switzerland North)
    ansible/                 Wazuh Manager tout-en-un + agent
```

Le dossier `lab-wazuh-azure/` contient la maquette réellement déployée pour valider le déploiement de Wazuh (les captures du dossier d'architecture en sont issues).

## Prérequis

- Terraform 1.5 ou plus
- Ansible avec la collection azure.azcollection
- Azure CLI (`az login`)

## Mise en route

```bash
# 1. Provisionnement
cd infrastructure/environments/prod
cp terraform.tfvars.example terraform.tfvars   # renseignez vos valeurs
terraform init
terraform plan -out=tfplan
terraform apply tfplan

# 2. Configuration et deploiement
cd ../../../ansible
cp inventory/azure_rm.yml.example inventory/azure_rm.yml
cp inventory/group_vars/all.yml.example inventory/group_vars/all.yml
ansible-playbook playbooks/hardening.yml
ansible-playbook playbooks/wazuh-agent.yml
ansible-playbook playbooks/deploy-apache.yml
```

## Reprise d'activité

```bash
./scripts/bascule-pra.sh
```

## Sécurité

Aucun secret n'est versionné. Les fichiers `terraform.tfvars`, `inventory/azure_rm.yml` et `group_vars/all.yml` sont ignorés par Git : seules les versions `.example` sont publiées. Les jetons et identifiants sont fournis par les variables protégées du pipeline.

## Licence

MIT, voir le fichier LICENSE.
EOF
