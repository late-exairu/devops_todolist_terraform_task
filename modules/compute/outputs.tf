output "vm_id" {
  description = "The ID of the virtual machine."
  value       = azurerm_linux_virtual_machine.main.id
}

output "vm_name" {
  description = "The name of the virtual machine."
  value       = azurerm_linux_virtual_machine.main.name
}

output "vm_private_ip_address" {
  description = "The private IP address of the virtual machine."
  value       = azurerm_network_interface.main.private_ip_address
}

output "vm_admin_username" {
  description = "The admin username of the virtual machine."
  value       = azurerm_linux_virtual_machine.main.admin_username
}

output "network_interface_id" {
  description = "The ID of the network interface."
  value       = azurerm_network_interface.main.id
}

output "ssh_public_key_id" {
  description = "The ID of the SSH public key resource."
  value       = azurerm_ssh_public_key.main.id
}

output "vm_extension_id" {
  description = "The ID of the CustomScript extension."
  value       = azurerm_virtual_machine_extension.app.id
}