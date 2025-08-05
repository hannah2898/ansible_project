resource "azurerm_availability_set" "win_avset" {
  name                = "N01703429-win-avset"
  location            = var.location
  resource_group_name = var.rg_name
  platform_fault_domain_count  = 2
  platform_update_domain_count = 5
  managed = true
}

resource "azurerm_public_ip" "win_pip" {
  name                = "N01703429-win-pip"
  location            = var.location
  resource_group_name = var.rg_name
  allocation_method   = "Dynamic"
  domain_name_label   = "n01703429-winvm"
}

resource "azurerm_network_interface" "win_nic" {
  name                = "N01703429-win-nic"
  location            = var.location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.win_pip.id
  }
}

resource "azurerm_windows_virtual_machine" "winvm" {
  name                = "N01704329-winvm"
  location            = var.location
  resource_group_name = var.rg_name
  size                = "Standard_B1ms"
  admin_username      = "azureuser"
  admin_password      = "SuperSecure123!" # Dev only!
  availability_set_id = azurerm_availability_set.win_avset.id

  network_interface_ids = [
    azurerm_network_interface.win_nic.id
  ]

  os_disk {
    name              = "N01703429-win-osdisk"
    caching           = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }

  boot_diagnostics {
    storage_account_uri = var.storage_account_uri
  }

  tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "Rajiv.Kulkarni"
    ExpirationDate = "2025-12-31"
    Environment    = "Learning"
  }
}

#resource "azurerm_virtual_machine_extension" "antimalware" {
#  name                 = "AntimalwareExtension"
#  virtual_machine_id   = azurerm_windows_virtual_machine.winvm.id
#  publisher            = "Microsoft.Azure.Security"
  #type                 = "IaaSAntimalware"
  #type_handler_version = "1.5"
 # settings             = "{}"
#}
