resource "azurerm_bastion_host" "this" {

  for_each = var.bastions

  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name

  sku = each.value.sku

  copy_paste_enabled     = true
  file_copy_enabled      = true
  ip_connect_enabled     = true
  shareable_link_enabled = false
  tunneling_enabled      = true

  ip_configuration {

    name                 = "bastion-ip-config"
    subnet_id            = var.subnet_id
    public_ip_address_id = var.public_ip_id
  }

  tags = {
    Environment = each.key
    ManagedBy   = "Terraform"
  }
}