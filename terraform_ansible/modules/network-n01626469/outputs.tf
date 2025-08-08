output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

output "subnet_name" {
  value = azurerm_subnet.subnet.name
}
output "postgres_subnet_id" {
  value = azurerm_subnet.postgres_subnet.id
}

output "subnet_id" {
  value = azurerm_subnet.subnet.id
}
#output "private_dns_zone_id" {
 # value = azurerm_private_dns_zone.postgres.id
#}
