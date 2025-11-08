resource "azurerm_resource_group" "example_resource_group1" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "example_virtual_network1" {
  name                = var.virtual_network_name
  location            = var.location
  resource_group_name = azurerm_resource_group.example_resource_group1.name

  address_space = ["10.0.0.0/16"]
}

