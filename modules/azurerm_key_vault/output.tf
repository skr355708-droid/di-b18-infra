output "key_vault_ids" {

  value = {
    for key, kv in azurerm_key_vault.this :
    key => kv.id
  }
}

output "key_vault_names" {

  value = {
    for key, kv in azurerm_key_vault.this :
    key => kv.name
  }
}