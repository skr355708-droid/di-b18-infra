output "bastion_ids" {

  value = {
    for key, bastion in azurerm_bastion_host.this :
    key => bastion.id
  }
}