variable "resource_group" {
  description = "The name of the resource group."
  type        = string
  default     = "my-resource-group"
}

variable "location" {
  description = "The location of the resource group."
  type        = string
  default     = "Denmark East"
}

variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
  default = {
    environment = "Production"
  }
}