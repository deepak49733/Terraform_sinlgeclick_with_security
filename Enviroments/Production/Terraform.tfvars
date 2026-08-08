rgs = {
  rg1 = {
    name                = "deepak_rg1"
    location            = "East US"
    resource_group_name = "deepak_rg1"
  }
}
vnet = {
  vnet1 = {
    name                = "deepak_vnet1"
    location            = "East US"
    resource_group_name = "deepak_rg1"
    address_space       = "10.0.0.0/16"
  }
}
subnet = {
  subnet1 = {
    name                 = "deepak_subnet1"
    location             = "East US"
    resource_group_name  = "deepak_rg1"
    virtual_network_name = "deepak_vnet1"
    address_prefix       = "10.0.1.0/24"
  }
}
nics = {
  nic1 = {
    name                 = "deepak_nic1"
    location             = "East US"
    resource_group_name  = "deepak_rg1"
    subnet_name          = "deepak_subnet1"
    virtual_network_name = "deepak_vnet1"
    public_ip_name       = "deepak_public_ip1"
  }
}
public_ip = {
  pip1 = {
    name                = "deepak_public_ip1"
    location            = "East US"
    resource_group_name = "deepak_rg1"
    allocation_method   = "Dynamic"
  }
}
vm = {
  vm1 = {
    nic_name            = "deepak_nic1"
    name                = "deepak_vm1"
    location            = "East US"
    resource_group_name = "deepak_rg1"
    vm_size             = "Standard_DS1_v2"
    admin_username      = "adminuser"
    admin_password      = "P@ssw0rd1234!"
    copmuter_name       = "deepakvm1"
    publisher           = "Canonical"
    offer               = "0001-com-ubuntu-server-jammy"
    sku                 = "22_04-lts-gen2"
    version             = "latest"
    admin_username      = "adminuser"
    admin_password      = "P@ssw0rd1234!"
    computer_name       = "deepak"
  }
}
