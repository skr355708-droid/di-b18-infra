output "resource_groups" {
  value = module.resource_group.resource_group_ids
}

output "virtual_networks" {
  value = module.virtual_network.vnet_ids
}

output "subnets" {
  value = module.subnet.subnet_ids
}

output "public_ips" {
  value = module.public_ip.public_ip_ids
}

output "key_vaults" {
  value = module.key_vault.key_vault_ids
}

output "load_balancers" {
  value = module.load_balancer.load_balancer_ids
}

output "bastions" {
  value = module.bastion.bastion_ids
}

output "application_gateways" {
  value = module.application_gateway.application_gateway_ids
}

output "virtual_machines" {
  value = module.virtual_machine.vm_ids
}