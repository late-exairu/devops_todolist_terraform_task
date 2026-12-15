variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The location of the resource group."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
}

# Network variables
variable "virtual_network_name" {
  description = "The name of the virtual network."
  type        = string
  default     = "vnet"
}

variable "virtual_network_address_space" {
  description = "The address space of the virtual network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

# Subnet variables
variable "virtual_network_subnet_name" {
  description = "The name of the subnet."
  type        = string
  default     = "default"
}

variable "virtual_network_subnet_address_prefix" {
  description = "The address prefix of the subnet."
  type        = string
  default     = "10.0.0.0/24"
}

# Security group variables
variable "network_security_group_name" {
  description = "The name of the network security group."
  type        = string
  default     = "defaultnsg"
}

# Public IP variables
variable "public_ip_name" {
  description = "The name of the public IP address."
  type        = string
  default     = "linuxboxpip"
}

variable "public_ip_allocation_method" {
  description = "The allocation method for the public IP address."
  type        = string
  default     = "Static"
}

variable "public_ip_domain_name_label_prefix" {
  description = "Prefix of the DNS label."
  type        = string
  default     = "matetask"
}