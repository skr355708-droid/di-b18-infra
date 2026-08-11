variable "load_balancers" {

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

variable "public_ip_ids" {
  type = map(string)
}