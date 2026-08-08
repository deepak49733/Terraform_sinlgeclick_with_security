variable "rgs" {}
variable "vnet" {}
variable "subnet" {}
variable "nics" {}
variable "public_ip" {}
variable "vm" {}
variable "bastion" {}
variable "app_gateway" {}
variable "load_balancer" {}
variable "key_vault" {}
variable "kv_secrets" {
  default = {}
}
