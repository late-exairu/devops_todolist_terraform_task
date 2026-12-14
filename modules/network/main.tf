resource "azurerm_network_security_group" "example" {
  name                = var.network_security_group_name
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
}

resource "azurerm_virtual_network" "example" {
  name                = var.virtual_network_name
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  address_space       = var.virtual_network_address_space
  dns_servers         = []

  subnet {
    name             = var.virtual_network_subnet_name
    address_prefixes = [var.virtual_network_subnet_address_prefix]
  }

  tags = {
    environment = var.tags["environment"]
  }
}

resource "random_integer" "random" {
  min = 10000
  max = 99999
}

resource "azurerm_public_ip" "example" {
  name                = var.public_ip_name
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  allocation_method   = var.public_ip_allocation_method
  domain_name_label   = "${var.public_ip_domain_name_label_prefix}${random_integer.random.result}"

  tags = {
    environment = var.tags["environment"]
  }
}
