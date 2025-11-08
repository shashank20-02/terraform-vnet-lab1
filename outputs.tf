output "public_ip_vmac1" {
  value = azurerm_linux_virtual_machine.example_vmac1.public_ip_address
}

output "public_ip_vmac2" {
  value = azurerm_linux_virtual_machine.example_vmac2.public_ip_address
}
