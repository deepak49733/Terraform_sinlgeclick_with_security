module "rg" {
    source = "../../Module/Resource_group"
    rgs    = var.rgs
  
}
module "vnet" {
    depends_on = [module.rg]
    source = "../../Module/virtaul_network"
    vnets  = var.vnet
  
}
module "subnet" {
    depends_on = [module.vnet]
    source  = "../../Module/subnet"
    subnets = var.subnet
  
}
module "public_ip" {
    depends_on = [module.rg]
    source = "../../Module/public_ip"
    pips   = var.public_ip
  
}
module "nic" {
    depends_on = [module.subnet, module.public_ip]
    source = "../../Module/network_interface"
    nics   = var.nics
  
}
module "vm" {
    depends_on = [module.nic]
    source = "../../Module/virtual_machine"
    vms    = var.vm
  
}
