variable "location" {
  description = "Région Azure pour le déploiement"
  type        = string
  default     = "France Central"
}

variable "project_name" {
  description = "Nom du projet (utilisé dans le nommage des ressources)"
  type        = string
  default     = "azure-terraform-infra"
}

variable "owner" {
  description = "Propriétaire du projet (tag)"
  type        = string
  default     = "bradley"
}

variable "admin_username" {
  description = "Nom d'utilisateur administrateur de la VM"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Chemin vers la clé publique SSH pour l'accès à la VM"
  type        = string
  default     = "C:/Users/bradl/.ssh/id_rsa.pub"
}

variable "allowed_ssh_ip" {
  description = "Adresse IP autorisée pour SSH (CIDR). Mettre votre IP publique pour sécuriser l'accès."
  type        = string
  default     = "*"
}
