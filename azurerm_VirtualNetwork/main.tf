resource "azurerm_virtual_network" "example" {
    for_each = var.virtual_networks
  name                = each.value.vnet_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space
  
  dynamic "subnet" {
    for_each = each.value.subnets != null ? each.value.subnets : []
    content {
      name             = subnet.value.subnet_name
      address_prefixes = subnet.value.address_prefixes
    }
  } 
 
}



# variable "virtual_networks" {
#   description = "Map of virtual networks to create"
#   type = map(object({
#     vnet_name       = string
#     location        = string
#     rg_name         = string
#     address_space   = list(string)
#     subnets = optional(list(object({
#       subnet_name      = string
#       address_prefixes = list(string)
#     })))
#   }))
# }