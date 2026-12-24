module "resource_groups" {
  source = "../child-modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_networks" {
  source = "../child-modules/azurerm_virtual_networks"
  vnets  = var.vnets

  depends_on = [module.resource_groups]
}

module "subnets" {
  source = "../child-modules/azurerm_subnet"
  snets  = var.snets

  depends_on = [module.virtual_networks]
}

module "public_ips" {
  source     = "../child-modules/azurerm_public_ip"
  public_ips = var.public_ips

  depends_on = [module.resource_groups]
}

module "linux_virtual_machine" {
  source = "../child-modules/azurerm_linux_virtual_machine"

  linux_virtual_machines = var.linux_virtual_machine

  depends_on = [
    module.subnets,
    module.public_ips
  ]
}