resource "azurerm_availability_set" "linux_avset" {
  name                         = "N01626469-linux-avset"
  location                     = var.location
  resource_group_name          = var.rg_name
  platform_fault_domain_count  = 2
  platform_update_domain_count = 5
  managed                      = true
}

resource "azurerm_public_ip" "linux_pip" {
  for_each            = toset(["Linuxvm1", "Linuxvm2", "Linuxvm3"])  # Update list if needed
  name                = "n01626469-pip-${each.key}"
  location            = var.location
  resource_group_name = var.rg_name
  allocation_method   = "Static"
  sku                 = "Basic"

domain_name_label   = "n01626469-${lower(each.key)}"
}

resource "azurerm_network_interface" "linux_nic" {
  for_each            = toset(var.linux_vm_names)
  name                = "N01626469-nic-${each.key}"
  location            = var.location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.linux_pip[each.key].id
  }
}	

resource "azurerm_linux_virtual_machine" "linux_vm" {
  for_each              = toset(var.linux_vm_names)
  name                  = "N01626469-${each.key}"
  location              = var.location
  resource_group_name   = var.rg_name
  size                  = "Standard_B1ms"
  admin_username        = "azureuser"
  availability_set_id   = azurerm_availability_set.linux_avset.id
  network_interface_ids = [
    azurerm_network_interface.linux_nic[each.key].id
  ]

  admin_password                  = "SuperSecure123!"  # <== Dev only, don’t use in prod
  disable_password_authentication = true

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("~/.ssh/id_rsa_azure.pub")
  }

  os_disk {
    name                 = "N01626469-osdisk-${each.key}"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "OpenLogic"
    offer     = "CentOS"
    sku       = "8_2"
    version   = "latest"
  }

  boot_diagnostics {
    storage_account_uri = var.storage_account_uri
  }

  tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "Hanna George"
    ExpirationDate = "2025-12-31"
    Environment    = "Learning"
  }
}


resource "null_resource" "display_hostname" {
  for_each = toset(var.linux_vm_names)

  provisioner "remote-exec" {
    inline = [
      "sleep 30",
      "hostname"
    ]
  }

  connection {
    type        = "ssh"
    user        = "azureuser"
    private_key = file("~/.ssh/id_rsa_azure")
    host        = azurerm_public_ip.linux_pip[each.key].ip_address
  }

  depends_on = [azurerm_public_ip.linux_pip]
}

resource "azurerm_virtual_machine_extension" "network_watcher" {
  for_each             = azurerm_linux_virtual_machine.linux_vm
  name                 = "NetworkWatcherAgentLinux-${each.key}"
  virtual_machine_id   = each.value.id
  publisher            = "Microsoft.Azure.NetworkWatcher"
  type                 = "NetworkWatcherAgentLinux"
  type_handler_version = "1.0"
  auto_upgrade_minor_version = true
}

resource "azurerm_virtual_machine_extension" "azure_monitor" {
  for_each             = azurerm_linux_virtual_machine.linux_vm
  name                 = "AzureMonitorLinuxAgent-${each.key}"
  virtual_machine_id   = each.value.id
  publisher            = "Microsoft.Azure.Monitor"
  type                 = "AzureMonitorLinuxAgent"
  type_handler_version = "1.0"
  auto_upgrade_minor_version = true
}
