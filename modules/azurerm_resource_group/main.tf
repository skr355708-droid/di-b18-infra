resource "azurerm_resource_group" "this" {

  for_each = var.resource_groups

  name     = each.value.name
  location = each.value.location

  tags = {
    Environment = each.key
    ManagedBy   = "Terraform"
    Project     = "di-b18"
  }
}