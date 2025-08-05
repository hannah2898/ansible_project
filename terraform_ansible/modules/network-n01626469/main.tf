resource "azurerm_virtual_network" "vnet" {
  name                = "N01626469-VNET"
  location            = var.location
  address_space       = ["10.0.0.0/16"]
  resource_group_name = var.rg_name
}

resource "azurerm_subnet" "subnet" {
  name                 = "N01626469-SUBNET"
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}
resource "azurerm_subnet" "postgres_subnet" {
  name                 = "N01626469-PG-SUBNET"
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.2.0/24"]

  delegation {
    name = "pg_delegate"
    service_delegation {
      name = "Microsoft.DBforPostgreSQL/flexibleServers"
      actions = [
        "Microsoft.Network/virtualNetworks/subnets/action"
      ]
    }
  }
}
#resource "azurerm_postgresql_flexible_server" "postgres" {
 # name                   = "n01626469-pgsql"
 # resource_group_name    = var.rg_name
 # location               = var.location
 # administrator_login    = "pgadmin"
 # administrator_password = "SuperSecurePassword123!"
 # sku_name               = "GP_Standard_D2s_v3"
 # version                = "13"
 # storage_mb             = 32768


 # private_dns_zone_id            = null   # or set to the actual zone id if using private access
 # public_network_access_enabled  = true
#  zone                           = "1"
#}


resource "azurerm_network_security_group" "nsg" {
  name                = "N01626469-NSG"
  location            = var.location
  resource_group_name = var.rg_name

  security_rule {
    name                       = "SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  # Repeat for ports 3389, 5985, 80
}

resource "azurerm_subnet_network_security_group_association" "assoc" {
  subnet_id                 = azurerm_subnet.subnet.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}
# Private DNS Zone for PostgreSQL
#resource "azurerm_private_dns_zone" "postgres" {
#  name                = "privatelink.postgres.database.azure.com"
#  resource_group_name = var.rg_name
#}

# Link DNS Zone to Virtual Network
#resource "azurerm_private_dns_zone_virtual_network_link" "postgres" {
 # name                  = "postgres-dns-link"
 # resource_group_name   = var.rg_name
#  private_dns_zone_name = azurerm_private_dns_zone.postgres.name
  #virtual_network_id    = azurerm_virtual_network.vnet.id
 # registration_enabled  = false
#}
