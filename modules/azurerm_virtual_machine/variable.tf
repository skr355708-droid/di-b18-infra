variable "virtual_machines" {

  type = map(object({

    name           = string
    size           = string
    admin_username = string
    subnet_key     = string

  }))
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "subnet_ids" {
  type = map(string)
}

variable "ssh_public_key" {
  type      = string
  sensitive = true
}