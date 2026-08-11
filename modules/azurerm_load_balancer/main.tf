resource "azurerm_lb" "this" {

  for_each = var.load_balancers

  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name

  sku = each.value.sku

  frontend_ip_configuration {

    name                 = "frontend"
    public_ip_address_id = var.public_ip_ids["lb"]
  }

  tags = {
    Environment = each.key
    ManagedBy   = "Terraform"
  }
}