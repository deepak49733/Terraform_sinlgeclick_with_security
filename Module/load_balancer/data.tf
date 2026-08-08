data "azurerm_subnet" "lb_subnets" {
  for_each             = var.load_balancers
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_network_interface" "backend_nics" {
  for_each            = var.backend_nics
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}
