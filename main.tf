terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~>5.0"
    }
  }
}

resource "azurerm_resource_group" "example" {
  name     = var.resource_group_name
  location = var.location_name
}