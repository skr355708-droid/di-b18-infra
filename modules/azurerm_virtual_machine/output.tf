output "vm_ids" {

  value = {
    for key, vm in azurerm_linux_virtual_machine.this :
    key => vm.id
  }
}

output "vm_names" {

  value = {
    for key, vm in azurerm_linux_virtual_machine.this :
    key => vm.name
  }
}

output "private_ip_addresses" {

  value = {
    for key, nic in azurerm_network_interface.this :
    key => nic.private_ip_address
  }
}