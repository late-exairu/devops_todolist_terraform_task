variable "vm_name" {
  description = "The name of the virtual machine."
  type        = string
  default     = "matebox"
}

variable "vm_size" {
  description = "The size of the virtual machine."
  type        = string
  default    = "Standard_DS1_v2"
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