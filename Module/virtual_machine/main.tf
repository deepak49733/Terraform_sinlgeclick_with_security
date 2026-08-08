resource "azurerm_virtual_machine" "vms" {
    for_each = var.vms
    name                  = each.value.name
    location              = each.value.location
    resource_group_name   = each.value.resource_group_name
    network_interface_ids = [data.azurerm_network_interface.nics[each.key].id]
    vm_size               = each.value.vm_size

    storage_image_reference {
        publisher = each.value.publisher
        offer     = each.value.offer
        sku       = each.value.sku
        version   = each.value.version
    }

    storage_os_disk {
        name              = "${each.value.name}-osdisk"
        caching           = "ReadWrite"
        create_option     = "FromImage"
        managed_disk_type = "Standard_LRS"
    }

    os_profile {
        computer_name  = each.value.computer_name
        admin_username = each.value.admin_username
        admin_password = each.value.admin_password
    }

    os_profile_linux_config {
        disable_password_authentication = false
    }
}