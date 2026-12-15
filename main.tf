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
  name     = var.resource_group_name
  location = var.location
}


module "network" {
  source = "./modules/network"

  resource_group_name                   = azurerm_resource_group.example.name
  location                              = azurerm_resource_group.example.location
  virtual_network_name                  = var.virtual_network_name
  virtual_network_address_space         = [var.vnet_address_prefix]
  virtual_network_subnet_name           = var.subnet_name
  virtual_network_subnet_address_prefix = var.subnet_address_prefix
  network_security_group_name           = var.network_security_group_name
  public_ip_name                        = var.public_ip_address_name
  public_ip_domain_name_label_prefix    = var.dns_label
  tags                                  = var.tags
}

module "compute" {
  source = "./modules/compute"

  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  subnet_id           = module.network.subnet_id
  public_ip_id        = module.network.public_ip_id
  vm_name             = var.vm_name
  vm_size             = var.vm_size
  ssh_public_key      = var.ssh_key_public
  tags                = var.tags
}

module "storage" {
  source = "./modules/storage"

  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  tags                = var.tags
}