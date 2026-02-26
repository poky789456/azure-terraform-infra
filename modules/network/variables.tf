##############################################
# Variables du module Network
##############################################

variable "environment" {
  description = "Environnement (dev ou prod)"
  type        = string
}

variable "location" {
  description = "Région Azure"
  type        = string
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "vnet_address_space" {
  description = "Plage d'adresses du VNet (CIDR)"
  type        = list(string)
}

variable "subnet_address_prefixes" {
  description = "Plage d'adresses du Subnet (CIDR)"
  type        = list(string)
}

variable "allowed_ssh_ip" {
  description = "IP autorisée pour SSH (CIDR). Utiliser '*' pour ouvrir à tous."
  type        = string
  default     = "*"
}

variable "tags" {
  description = "Tags à appliquer aux ressources"
  type        = map(string)
  default     = {}
}
