resource "azurerm_network_interface" "this" {

  for_each = var.virtual_machines

  name                = "${each.value.name}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {

    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.value.subnet_key]
    private_ip_address_allocation = "Dynamic"
  }

  tags = {
    Environment = "managed"
    ManagedBy   = "Terraform"
  }
}


resource "azurerm_linux_virtual_machine" "this" {

  for_each = var.virtual_machines

  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name

  size = each.value.size

  admin_username = each.value.admin_username

  network_interface_ids = [
    azurerm_network_interface.this[each.key].id
  ]

  disable_password_authentication = true

  admin_ssh_key {

    username   = each.value.admin_username
    public_key = var.ssh_public_key
  }

  os_disk {

    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  source_image_reference {

    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  tags = {
    Environment = "managed"
    ManagedBy   = "Terraform"
  }
}