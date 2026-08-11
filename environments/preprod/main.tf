module "resource_group" {

  source = "../../modules/azurerm_resource_group"

  resource_groups = var.resource_groups
}
module "virtual_network" {

  source = "../../modules/azurerm_virtual_network"

  virtual_networks = var.virtual_networks

  resource_group_name = values(var.resource_groups)[0].name
  location            = var.location
}
module "subnet" {

  source = "../../modules/azurerm_subnet"

  subnets = var.subnets

  resource_group_name = values(var.resource_groups)[0].name

  virtual_network_name = module.virtual_network.vnet_names["preprod"]
}
module "public_ip" {

  source = "../../modules/azurerm_public_ip"

  public_ips = var.public_ips

  resource_group_name = values(var.resource_groups)[0].name
  location            = var.location
}
module "key_vault" {

  source = "../../modules/azurerm_key_vault"

  key_vaults = var.key_vaults

  resource_group_name = values(var.resource_groups)[0].name
  location            = var.location
}
module "load_balancer" {

  source = "../../modules/azurerm_load_balancer"

  load_balancers = var.load_balancers

  resource_group_name = values(var.resource_groups)[0].name
  location            = var.location

  public_ip_ids = module.public_ip.public_ip_ids
}
module "bastion" {

  source = "../../modules/azurerm_bastion"

  bastions = var.bastions

  resource_group_name = values(var.resource_groups)[0].name
  location            = var.location

  subnet_id = module.subnet.subnet_ids["AzureBastionSubnet"]

  public_ip_id = module.public_ip.public_ip_ids["bastion"]
}
module "application_gateway" {

  source = "../../modules/azurerm_application_gateway"

  application_gateways = var.application_gateways

  resource_group_name = values(var.resource_groups)[0].name
  location            = var.location

  subnet_id = module.subnet.subnet_ids["gateway"]

  public_ip_id = module.public_ip.public_ip_ids["appgw"]
}

module "virtual_machine" {

  source = "../../modules/azurerm_virtual_machine"

  virtual_machines = var.virtual_machines

  resource_group_name = values(var.resource_groups)[0].name
  location            = var.location

  subnet_ids = module.subnet.subnet_ids

  ssh_public_key = var.ssh_public_key
}