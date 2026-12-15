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

variable "pip_address_allocation" {
  description = "The allocation method for the private IP address."
  type        = string
  default     = "Dynamic"
}

variable "vm_name" {
  description = "The name of the virtual machine."
  type        = string
  default     = "matebox"
}

variable "vm_size" {
  description = "The size of the virtual machine."
  type        = string
  default     = "Standard_DS1_v2"
}

variable "vm_admin_username" {
  description = "The admin username for the virtual machine."
  type        = string
  default     = "testadmin"
}

variable "ssh_key_name" {
  description = "The name of the SSH public key."
  type        = string
  default     = "linuxboxsshkey"
}

variable "ssh_public_key_path" {
  description = "The path to the SSH public key."
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "subnet_id" {
  description = "The ID of the subnet to attach to the network interface."
  type        = string
}

variable "public_ip_id" {
  description = "The ID of the public IP address to attach to the network interface."
  type        = string
}