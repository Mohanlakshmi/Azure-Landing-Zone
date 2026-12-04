data "azurerm_resource_group" "platform" {
  name = var.resource_group_name
}

module "hub_network" {
  source              = "../../../modules/virtual-network"
  vnet_name           = var.hub_vnet_name
  location            = var.location
  resource_group_name = data.azurerm_resource_group.platform.name
  address_space       = var.hub_address_space
  subnets             = var.hub_subnets
  tags                = var.tags
}