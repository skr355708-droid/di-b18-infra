variable "subscription_id" {
  type = string
}

variable "location" {
  type = string
}

variable "environment" {
  type = string
}

variable "project_name" {
  type = string
}

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "virtual_networks" {
  type = map(object({
    name          = string
    address_space = list(string)
  }))
}

variable "subnets" {
  type = map(object({
    name              = string
    address_prefixes  = list(string)
    service_endpoints = optional(list(string), [])
  }))
}

variable "public_ips" {
  type = map(object({
    name              = string
    allocation_method = string
    sku               = string
  }))
}

variable "key_vaults" {
  type = map(object({
    name = string
    sku  = string
  }))
}

variable "load_balancers" {
  type = map(object({
    name = string
    sku  = string
  }))
}

variable "bastions" {
  type = map(object({
    name = string
    sku  = string
  }))
}

variable "application_gateways" {
  type = map(object({
    name     = string
    sku_name = string
    sku_tier = string
    capacity = number
  }))
}

variable "virtual_machines" {
  type = map(object({
    name           = string
    size           = string
    admin_username = string
    subnet_key     = string
  }))
}
variable "ssh_public_key" {
  description = "SSH public key for Linux virtual machines"
  type        = string
}