resource "azurerm_resource_group" "rg" {
  name     = "rgroup-N01626469"
  location = var.location

  tags = var.tags
}
