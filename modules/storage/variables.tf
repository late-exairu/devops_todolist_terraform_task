variable "storage_account_name" {
  description = "The name of the storage account."
  type        = string
  default     = "mateterraform"
}

variable "storage_container_name" {
  description = "The name of the storage container."
  type        = string
  default     = "task-artifacts"
}

variable "storage_container_access_type" {
  description = "The access type for the storage container."
  type        = string
  default     = "private"
}

variable "storage_account_tier" {
  description = "The tier for the storage account."
  type        = string
  default     = "Standard"
}

variable "storage_account_replication_type" {
  description = "The replication type for the storage account."
  type        = string
  default     = "LRS"
}