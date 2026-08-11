output "load_balancer_ids" {

  value = {
    for key, lb in azurerm_lb.this :
    key => lb.id
  }
}

output "load_balancer_names" {

  value = {
    for key, lb in azurerm_lb.this :
    key => lb.name
  }
}