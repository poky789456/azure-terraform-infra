output "resource_group_name" {
  description = "Nom du Resource Group"
  value       = module.network.resource_group_name
}

output "vm_public_ip" {
  description = "Adresse IP publique de la VM"
  value       = module.network.public_ip_address
}

output "vm_private_ip" {
  description = "Adresse IP privée de la VM"
  value       = module.network.private_ip_address
}

output "vm_name" {
  description = "Nom de la VM"
  value       = module.compute.vm_name
}

output "admin_username" {
  description = "Nom d'utilisateur SSH"
  value       = var.admin_username
}

output "ssh_command" {
  description = "Commande SSH pour se connecter à la VM"
  value       = "ssh ${var.admin_username}@${module.network.public_ip_address}"
}

output "http_url" {
  description = "URL HTTP pour accéder à Nginx"
  value       = "http://${module.network.public_ip_address}"
}

output "workspace" {
  description = "Workspace Terraform actif"
  value       = terraform.workspace
}
