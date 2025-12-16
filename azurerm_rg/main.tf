resource "azurerm_resource_group" "example" {
for_each = var.resource_groups
  name     = each.value.rg_name
  location = each.value.location
}

# variable "resource_groups" {
#   type    = map(object({
#     rg_name  = string
#     location = string
#   }))
    
# }