terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>5.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "example" {
  name     = var.resource_group
  location = var.location
}


# module "compute" {
#   source              = "./modules/compute"
#   resource_group_name = module.network.resource_group_name
#   location            = module.network.resource_group_location
#   subnet_id           = module.network.subnet_id
#   public_ip_id        = module.network.public_ip_id
# }