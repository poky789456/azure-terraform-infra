##############################################
# Variables du module Compute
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

variable "resource_group_name" {
  description = "Nom du Resource Group (fourni par le module network)"
  type        = string
}

variable "nic_id" {
  description = "ID de la Network Interface (fourni par le module network)"
  type        = string
}

variable "vm_size" {
  description = "Taille de la VM Azure"
  type        = string
}

variable "admin_username" {
  description = "Nom d'utilisateur administrateur"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Chemin vers la clé publique SSH"
  type        = string
}

variable "tags" {
  description = "Tags à appliquer aux ressources"
  type        = map(string)
  default     = {}
}
