variable "resource_groups" {
  description = "Map of resource groups"
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

resource "azurerm_resource_group" "this" {
  for_each = var.resource_groups

  name     = each.value.name
  location = each.value.location
  tags     = lookup(each.value, "tags", {})
}

output "ids" {
  description = "Resource group IDs keyed by map key"
  value       = { for k, v in azurerm_resource_group.this : k => v.id }
}

output "names" {
  description = "Resource group names keyed by map key"
  value       = { for k, v in azurerm_resource_group.this : k => v.name }
}

output "locations" {
  description = "Resource group locations keyed by map key"
  value       = { for k, v in azurerm_resource_group.this : k => v.location }
}
