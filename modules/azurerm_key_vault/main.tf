data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "this" {

  for_each = var.key_vaults

  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name

  tenant_id = data.azurerm_client_config.current.tenant_id

  sku_name = each.value.sku

  purge_protection_enabled   = true
  soft_delete_retention_days = 90

  public_network_access_enabled = true

  tags = {
    Environment = each.key
    ManagedBy   = "Terraform"
  }
}