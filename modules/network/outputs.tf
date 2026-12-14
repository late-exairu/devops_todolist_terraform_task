output "virtual_network_id" {
  description = "The ID of the virtual network."
  value       = azurerm_virtual_network.example.id
}

output "virtual_network_name" {
  description = "The name of the virtual network."
  value       = azurerm_virtual_network.example.name
}

output "subnet_id" {
  description = "The ID of the subnet."
  value       = one(azurerm_virtual_network.example.subnet).id
}

output "network_security_group_id" {
  description = "The ID of the network security group."
  value       = azurerm_network_security_group.example.id
}

output "public_ip_id" {
  description = "The ID of the public IP address."
  value       = azurerm_public_ip.example.id
}

output "public_ip_address" {
  description = "The allocated public IP address."
  value       = azurerm_public_ip.example.ip_address
}

output "public_ip_fqdn" {
  description = "The fully qualified domain name of the public IP."
  value       = azurerm_public_ip.example.fqdn
}