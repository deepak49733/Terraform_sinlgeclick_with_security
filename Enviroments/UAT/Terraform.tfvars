rgs = {
  rg1 = {
    name                = "deepak_rg1_uat"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
  }
}
rgs = {
  rg2 = {
    name                = "deepak_rg1_uat1"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
  }
}


vnet = {
  vnet1 = {
    name                = "deepak_vnet1_uat"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
    address_space       = "10.0.0.0/16"
  }
}

subnet = {
  frontend_subnet = {
    name                 = "frontend_subnet_uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    virtual_network_name = "deepak_vnet1_uat"
    address_prefix       = "10.0.1.0/24"
  }
  backend_subnet = {
    name                 = "backend_subnet_uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    virtual_network_name = "deepak_vnet1_uat"
    address_prefix       = "10.0.2.0/24"
  }
  appgw_subnet = {
    name                 = "appgw_subnet_uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    virtual_network_name = "deepak_vnet1_uat"
    address_prefix       = "10.0.3.0/24"
  }
  bastion_subnet = {
    name                 = "AzureBastionSubnet"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    virtual_network_name = "deepak_vnet1_uat"
    address_prefix       = "10.0.250.0/26"
  }
}

public_ip = {
  pip_appgw = {
    name                = "deepak_appgw_pip_uat"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
    allocation_method   = "Static"
  }
  pip_bastion = {
    name                = "deepak_bastion_pip_uat"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
    allocation_method   = "Static"
  }
}

nics = {
  frontend_nic1 = {
    name                 = "deepak_frontend_nic1_uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    subnet_name          = "frontend_subnet_uat"
    virtual_network_name = "deepak_vnet1_uat"
  }
  frontend_nic2 = {
    name                 = "deepak_frontend_nic2_uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    subnet_name          = "frontend_subnet_uat"
    virtual_network_name = "deepak_vnet1_uat"
  }
  backend_nic1 = {
    name                 = "deepak_backend_nic1_uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    subnet_name          = "backend_subnet_uat"
    virtual_network_name = "deepak_vnet1_uat"
  }
  backend_nic2 = {
    name                 = "deepak_backend_nic2_uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    subnet_name          = "backend_subnet_uat"
    virtual_network_name = "deepak_vnet1_uat"
  }
}

vm = {
  frontend_vm1 = {
    nic_name            = "deepak_frontend_nic1_uat"
    name                = "deepak-frontend-vm1-uat"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
    vm_size             = "Standard_DS1_v2"
    admin_username      = "adminuser"
    admin_password      = "P@ssw0rd1234!"
    computer_name       = "fe-vm1-uat"
    publisher           = "Canonical"
    offer               = "0001-com-ubuntu-server-jammy"
    sku                 = "22_04-lts-gen2"
    version             = "latest"
  }
  frontend_vm2 = {
    nic_name            = "deepak_frontend_nic2_uat"
    name                = "deepak-frontend-vm2-uat"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
    vm_size             = "Standard_DS1_v2"
    admin_username      = "adminuser"
    admin_password      = "P@ssw0rd1234!"
    computer_name       = "fe-vm2-uat"
    publisher           = "Canonical"
    offer               = "0001-com-ubuntu-server-jammy"
    sku                 = "22_04-lts-gen2"
    version             = "latest"
  }
  backend_vm1 = {
    nic_name            = "deepak_backend_nic1_uat"
    name                = "deepak-backend-vm1-uat"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
    vm_size             = "Standard_DS1_v2"
    admin_username      = "adminuser"
    admin_password      = "P@ssw0rd1234!"
    computer_name       = "be-vm1-uat"
    publisher           = "Canonical"
    offer               = "0001-com-ubuntu-server-jammy"
    sku                 = "22_04-lts-gen2"
    version             = "latest"
  }
  backend_vm2 = {
    nic_name            = "deepak_backend_nic2_uat"
    name                = "deepak-backend-vm2-uat"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
    vm_size             = "Standard_DS1_v2"
    admin_username      = "adminuser"
    admin_password      = "P@ssw0rd1234!"
    computer_name       = "be-vm2-uat"
    publisher           = "Canonical"
    offer               = "0001-com-ubuntu-server-jammy"
    sku                 = "22_04-lts-gen2"
    version             = "latest"
  }
}

bastion = {
  bastion1 = {
    name                 = "deepak-bastion-uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    subnet_name          = "AzureBastionSubnet"
    virtual_network_name = "deepak_vnet1_uat"
    public_ip_name       = "deepak_bastion_pip_uat"
  }
}

app_gateway = {
  appgw1 = {
    name                 = "deepak-appgw-uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    subnet_name          = "appgw_subnet_uat"
    virtual_network_name = "deepak_vnet1_uat"
    public_ip_name       = "deepak_appgw_pip_uat"
  }
}

load_balancer = {
  lb1 = {
    name                 = "deepak-backend-lb-uat"
    location             = "East US"
    resource_group_name  = "deepak_rg1_uat"
    subnet_name          = "backend_subnet_uat"
    virtual_network_name = "deepak_vnet1_uat"
  }
}

key_vault = {
  kv1 = {
    name                = "deepak-kv-uat-992"
    location            = "East US"
    resource_group_name = "deepak_rg1_uat"
  }
}

kv_secrets = {
  vm_password = {
    kv_key = "kv1"
    name   = "vm-admin-password"
    value  = "P@ssw0rd1234!"
  }
}

