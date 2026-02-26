# Infrastructure Azure + Terraform + Ansible

## Guide de déploiement

### Prérequis

- [Terraform](https://www.terraform.io/downloads) >= 1.3
- [Azure CLI](https://docs.microsoft.com/fr-fr/cli/azure/install-azure-cli) (connecté avec `az login`)
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/) >= 2.12
- Une paire de clés SSH (`~/.ssh/id_rsa` et `~/.ssh/id_rsa.pub`)

### Étape 1 : Terraform - Provisionner l'infrastructure

```bash
cd azure-terraform-infra

terraform init

terraform workspace new dev
terraform workspace new prod
terraform workspace select dev

terraform plan -var-file="dev.tfvars"

terraform apply -var-file="dev.tfvars"

terraform output
```

Pour l'environnement prod :

```bash
terraform workspace select prod
terraform plan -var-file="prod.tfvars"
terraform apply -var-file="prod.tfvars"
```

### Étape 2 : Ansible - Configurer la VM

```bash
export VM_IP=$(terraform output -raw vm_public_ip)

cd ansible

ansible-playbook -i inventory.ini playbook.yml
```

### Étape 3 : Vérifier

```bash
ssh azureuser@$VM_IP

curl http://$VM_IP/

curl http://$VM_IP/nginx
```

---

### Pourquoi SSH est ouvert à `0.0.0.0/0` par défaut ?

En environnement de développement/formation, il n'est pas toujours possible de connaître à l'avance l'IP publique de connexion (IP dynamique, VPN, etc.). Pour sécuriser en production, il suffit de spécifier l'IP autorisée dans la variable `allowed_ssh_ip` :

```bash
terraform apply -var="allowed_ssh_ip=203.0.113.50/32"
```


---

## Nettoyage

```bash
terraform workspace select dev
terraform destroy -var-file="dev.tfvars"

terraform workspace select prod
terraform destroy -var-file="prod.tfvars"
```

---