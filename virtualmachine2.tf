
resource "azurerm_subnet" "example_subnet2" {
  name                 = "subnet2"
  resource_group_name  = azurerm_resource_group.example_resource_group1.name
  virtual_network_name = azurerm_virtual_network.example_virtual_network1.name
  address_prefixes     = ["10.0.2.0/24"]
}



resource "azurerm_public_ip" "example_public_ip2" {
  name                = "public-ip2"
  resource_group_name = azurerm_resource_group.example_resource_group1.name
  location            = azurerm_resource_group.example_resource_group1.location
  allocation_method   = "Static"
}



resource "azurerm_network_interface" "example_nic2" {
  name                = "nic2"
  resource_group_name = azurerm_resource_group.example_resource_group1.name
  location            = azurerm_resource_group.example_resource_group1.location

  ip_configuration {
    name                          = "internal-ipconfig2"
    subnet_id                     = azurerm_subnet.example_subnet2.id
    public_ip_address_id          = azurerm_public_ip.example_public_ip2.id
    private_ip_address_allocation = "Dynamic"
  }
}


resource "azurerm_network_security_group" "example-nsg2" {
  name                = "nsg2"
  resource_group_name = azurerm_resource_group.example_resource_group1.name
  location            = azurerm_resource_group.example_resource_group1.location
}

resource "azurerm_network_security_rule" "example-nsr2" {
  name                        = "nsr2"
  resource_group_name         = azurerm_resource_group.example_resource_group1.name
  network_security_group_name = azurerm_network_security_group.example-nsg2.name
  access                      = "Allow"
  priority                    = 101
  direction                   = "Inbound"
  protocol                    = "Tcp"
  source_address_prefix       = "49.36.235.137"
  destination_address_prefix  = "*"
  source_port_range           = "*"
  destination_port_range      = "22"
}

resource "azurerm_network_interface_security_group_association" "association2" {
  network_interface_id      = azurerm_network_interface.example_nic2.id
  network_security_group_id = azurerm_network_security_group.example-nsg2.id
}

resource "azurerm_linux_virtual_machine" "example_vmac2" {
  name                            = "vmac2"
  resource_group_name             = azurerm_resource_group.example_resource_group1.name
  location                        = azurerm_resource_group.example_resource_group1.location
  size                            = "Standard_B1s"
  admin_username                  = "adminuser"
  disable_password_authentication = false
  admin_password                  = var.virtual_machine_password
  network_interface_ids = [
    azurerm_network_interface.example_nic2.id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
