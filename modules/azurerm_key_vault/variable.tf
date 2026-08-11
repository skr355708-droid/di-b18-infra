variable "key_vaults" {

  type = map(object({
    name = string
    sku  = string
  }))
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}