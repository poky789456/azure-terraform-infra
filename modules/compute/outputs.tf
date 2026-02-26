##############################################
# Outputs du module Compute
##############################################

output "vm_name" {
  description = "Nom de la VM"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "vm_id" {
  description = "ID de la VM"
  value       = azurerm_linux_virtual_machine.vm.id
}
