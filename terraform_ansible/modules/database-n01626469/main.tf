resource "random_password" "postgres_pwd" {
  length  = 16
  special = true
}

resource "azurerm_postgresql_flexible_server" "n01626469-pgsql" {
  name                   = "n01626469-pgsql"
  resource_group_name    = var.rg_name
  location              = var.location
  version               = "12"
  zone                  = 1
  # Remove these VNet-related configurations:
  # delegated_subnet_id    = ...
  # private_dns_zone_id    = ...
  
  # Use public access instead
  public_network_access_enabled = false
  
  administrator_login    = "adminuser"
  administrator_password = "Password@123"  # or your password variable
  
  storage_mb = 32768
  sku_name   = "B_Standard_B1ms"
}
resource "azurerm_postgresql_flexible_server_database" "defaultdb" {
  name      = "defaultdb"
  server_id = azurerm_postgresql_flexible_server.n01626469-pgsql.id
  charset   = "UTF8"
  collation = "en_US.utf8"
}

