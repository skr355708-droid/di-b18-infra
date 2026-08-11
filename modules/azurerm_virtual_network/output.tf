output "vnet_ids" {

  value = {
    for key, vnet in azurerm_virtual_network.this :
    key => vnet.id
  }
}

output "vnet_names" {

  value = {
    for key, vnet in azurerm_virtual_network.this :
    key => vnet.name
  }
}