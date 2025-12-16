variable "virtual_networks" {
  description = "Virtual networks with subnets"
  type = map(object({
    name                = string
    address_space       = list(string)
    location            = string
    resource_group_name = string
    subnets = map(object({
      address_prefixes = list(string)
    }))
    tags = optional(map(string), {})
  }))
}

locals {
  subnets = {
    for item in flatten([
      for vnet_key, vnet in var.virtual_networks : [
        for subnet_key, subnet in vnet.subnets : {
          key              = "${vnet_key}.${subnet_key}"
          vnet_key         = vnet_key
          subnet_key       = subnet_key
          vnet_name        = vnet.name
          resource_group   = vnet.resource_group_name
          address_prefixes = subnet.address_prefixes
        }
      ]
      ]) : item.key => {
      vnet_key         = item.vnet_key
      subnet_key       = item.subnet_key
      vnet_name        = item.vnet_name
      resource_group   = item.resource_group
      address_prefixes = item.address_prefixes
    }
  }
}

resource "azurerm_virtual_network" "this" {
  for_each = var.virtual_networks

  name                = each.value.name
  address_space       = each.value.address_space
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = lookup(each.value, "tags", {})
}

resource "azurerm_subnet" "this" {
  for_each = local.subnets

  name                 = each.value.subnet_key
  resource_group_name  = each.value.resource_group
  virtual_network_name = each.value.vnet_name
  address_prefixes     = each.value.address_prefixes
}

output "vnet_ids" {
  description = "Virtual network IDs keyed by input key"
  value       = { for k, v in azurerm_virtual_network.this : k => v.id }
}

output "subnet_ids" {
  description = "Subnet IDs keyed by vnet key then subnet key"
  value = {
    for vnet_key, vnet in var.virtual_networks : vnet_key => {
      for subnet_key, subnet in vnet.subnets : subnet_key => azurerm_subnet.this["${vnet_key}.${subnet_key}"].id
    }
  }
}
