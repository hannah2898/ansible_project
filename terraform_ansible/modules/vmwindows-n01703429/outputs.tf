output "win_hostname" {
  value = azurerm_windows_virtual_machine.winvm.name
}

output "win_fqdn" {
  value = azurerm_public_ip.win_pip.fqdn
}

output "win_private_ip" {
  value = azurerm_network_interface.win_nic.ip_configuration[0].private_ip_address
}

output "win_public_ip" {
  value = azurerm_public_ip.win_pip.ip_address
}
output "vm_id" {
  value = azurerm_windows_virtual_machine.winvm.id
}
