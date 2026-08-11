output "public_ip_ids" {

  value = {
    for key, pip in azurerm_public_ip.this :
    key => pip.id
  }
}

output "public_ip_addresses" {

  value = {
    for key, pip in azurerm_public_ip.this :
    key => pip.ip_address
  }
}