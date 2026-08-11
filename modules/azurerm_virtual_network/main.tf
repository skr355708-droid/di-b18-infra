resource "azurerm_virtual_network" "this" {

  for_each = var.virtual_networks

  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name

  address_space = each.value.address_space

  tags = {
    Environment = each.key
    ManagedBy   = "Terraform"
  }
}