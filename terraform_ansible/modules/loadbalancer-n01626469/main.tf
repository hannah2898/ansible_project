resource "azurerm_public_ip" "lb_pip" {
  name                = "N01626469-lb-pip"
  location            = var.location
  resource_group_name = var.rg_name
  allocation_method   = "Static"
  sku                 = "Basic"
  domain_name_label   = "n01626469-lb"
}

resource "azurerm_lb" "lb" {
  name                = "N01626469-loadbalancer"
  location            = var.location
  resource_group_name = var.rg_name
  sku                 = "Basic"

  frontend_ip_configuration {
    name                 = "LoadBalancerFrontEnd"
    public_ip_address_id = azurerm_public_ip.lb_pip.id
  }
}

resource "azurerm_lb_backend_address_pool" "lb_backend" {
  name                = "N01626469-backendpool"
  loadbalancer_id     = azurerm_lb.lb.id
}

resource "azurerm_network_interface_backend_address_pool_association" "lb_assoc" {
  count = length(var.linux_vm_nic_ids)

  network_interface_id    = var.linux_vm_nic_ids[count.index]
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.lb_backend.id
}

resource "azurerm_lb_probe" "lb_probe" {
  name                = "N01626469-http-probe"
  loadbalancer_id     = azurerm_lb.lb.id
  protocol            = "Tcp"
  port                = 80
  interval_in_seconds = 15
  number_of_probes    = 2
}

resource "azurerm_lb_rule" "lb_rule" {
  name                           = "http-rule"
  loadbalancer_id                = azurerm_lb.lb.id
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "LoadBalancerFrontEnd"
  backend_address_pool_ids        = [
					azurerm_lb_backend_address_pool.lb_backend.id
				    ]
  probe_id                       = azurerm_lb_probe.lb_probe.id
}
