resource "azurerm_lb" "load_balancers" {
  for_each            = var.load_balancers
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                          = "internal-frontend-ip"
    subnet_id                     = data.azurerm_subnet.lb_subnets[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_lb_backend_address_pool" "backend_pools" {
  for_each        = var.load_balancers
  loadbalancer_id = azurerm_lb.load_balancers[each.key].id
  name            = "backend-vms-pool"
}

resource "azurerm_lb_probe" "health_probes" {
  for_each        = var.load_balancers
  loadbalancer_id = azurerm_lb.load_balancers[each.key].id
  name            = "http-health-probe"
  port            = 80
}

resource "azurerm_lb_rule" "lb_rules" {
  for_each                       = var.load_balancers
  loadbalancer_id                = azurerm_lb.load_balancers[each.key].id
  name                           = "http-rule"
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "internal-frontend-ip"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.backend_pools[each.key].id]
  probe_id                       = azurerm_lb_probe.health_probes[each.key].id
}

resource "azurerm_network_interface_backend_address_pool_association" "nic_assocs" {
  for_each                = data.azurerm_network_interface.backend_nics
  network_interface_id    = each.value.id
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.backend_pools[var.lb_key].id
}
