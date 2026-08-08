module "rg" {
  source = "../../Module/Resource_group"
  rgs    = var.rgs
}

module "vnet" {
  depends_on = [module.rg]
  source     = "../../Module/virtaul_network"
  vnets      = var.vnet
}

module "subnet" {
  depends_on = [module.vnet]
  source     = "../../Module/subnet"
  subnets    = var.subnet
}

module "public_ip" {
  depends_on = [module.rg]
  source     = "../../Module/public_ip"
  pips       = var.public_ip
}

module "nic" {
  depends_on = [module.subnet, module.public_ip]
  source     = "../../Module/network_interface"
  nics       = var.nics
}

module "vm" {
  depends_on = [module.nic]
  source     = "../../Module/virtual_machine"
  vms        = var.vm
}

module "bastion" {
  depends_on = [module.subnet, module.public_ip]
  source     = "../../Module/bastion"
  bastions   = var.bastion
}

module "application_gateway" {
  depends_on   = [module.subnet, module.public_ip, module.nic]
  source       = "../../Module/application_gateway"
  app_gateways = var.app_gateway
  frontend_nics = {
    nic1 = var.nics.frontend_nic1
    nic2 = var.nics.frontend_nic2
  }
}

module "load_balancer" {
  depends_on     = [module.subnet, module.nic]
  source         = "../../Module/load_balancer"
  load_balancers = var.load_balancer
  backend_nics = {
    nic1 = var.nics.backend_nic1
    nic2 = var.nics.backend_nic2
  }
  lb_key = "lb1"
}

module "key_vault" {
  depends_on = [module.rg]
  source     = "../../Module/key_vault"
  key_vaults = var.key_vault
  secrets    = var.kv_secrets
}
