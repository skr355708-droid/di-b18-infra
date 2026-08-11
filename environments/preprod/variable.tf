variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "resource_groups" {
  description = "Resource groups configuration"
  type = map(object({
    name     = string
    location = string
  }))
}

variable "virtual_networks" {
  description = "Virtual network configuration"

  type = map(object({
    name          = string
    address_space = list(string)
  }))
}

variable "subnets" {
  description = "Subnet configuration"

  type = map(object({
    name             = string
    address_prefixes = list(string)
    service_endpoints = optional(list(string), [])
  }))
}

variable "public_ips" {
  description = "Public IP configuration"

  type = map(object({
    name              = string
    allocation_method = string
    sku               = string
  }))
}

variable "key_vaults" {
  description = "Key Vault configuration"

  type = map(object({
    name = string
    sku  = string
  }))
}

variable "load_balancers" {
  description = "Load balancer configuration"

  type = map(object({
    name = string
    sku  = string
  }))
}

variable "bastions" {
  description = "Azure Bastion configuration"

  type = map(object({
    name = string
    sku  = string
  }))
}

variable "application_gateways" {
  description = "Application Gateway configuration"

  type = map(object({
    name = string
    sku_name = string
    sku_tier = string
    capacity = number
  }))
}

variable "virtual_machines" {
  description = "Virtual machine configuration"

  type = map(object({
    name           = string
    size           = string
    admin_username = string
    subnet_key     = string
  }))
}
variable "ssh_public_key" {
  type      = string
  sensitive = true
}