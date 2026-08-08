data "azurerm_subnet" "subnets" {
   for_each = var.nics
   name                 = each.value.subnet_name
   resource_group_name  = each.value.resource_group_name
   virtual_network_name = each.value.virtual_network_name
 
  
}


data "azurerm_public_ip" "pips" {
   for_each = { for k, v in var.nics : k => v if lookup(v, "public_ip_name", null) != null && lookup(v, "public_ip_name", "") != "" }
   name                = each.value.public_ip_name      
   resource_group_name = each.value.resource_group_name
  
}