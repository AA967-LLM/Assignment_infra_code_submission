variable "virtual_networks" {
  description = "Map of virtual networks to create"
  type = map(object({
    vnet_name       = string
    location        = string
    rg_name         = string
    address_space   = list(string)
    subnets = optional(list(object({
      subnet_name      = string
      address_prefixes = list(string)
    })))
  }))
}