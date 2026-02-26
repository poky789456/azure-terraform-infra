# Variables spécifiques à l'environnement dev
# Usage : terraform plan -var-file="dev.tfvars"

location            = "France Central"
project_name        = "infraproject"
owner               = "bradley"
admin_username      = "azureuser"
ssh_public_key_path = "~/.ssh/id_rsa.pub"
allowed_ssh_ip      = "*"
