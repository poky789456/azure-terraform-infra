
output "resource_group_name" {
  description = "Nom du Resource Group"
  value       = azurerm_resource_group.rg.name
}

output "resource_group_location" {
  description = "Localisation du Resource Group"
  value       = azurerm_resource_group.rg.location
}

output "vnet_name" {
  description = "Nom du Virtual Network"
  value       = azurerm_virtual_network.vnet.name
}

output "subnet_id" {
  description = "ID du Subnet"
  value       = azurerm_subnet.subnet.id
}

output "nsg_id" {
  description = "ID du Network Security Group"
  value       = azurerm_network_security_group.nsg.id
}

output "nic_id" {
  description = "ID de la Network Interface"
  value       = azurerm_network_interface.nic.id
}

output "public_ip_address" {
  description = "Adresse IP publique"
  value       = azurerm_public_ip.pip.ip_address
}

output "private_ip_address" {
  description = "Adresse IP privée"
  value       = azurerm_network_interface.nic.private_ip_address
}
