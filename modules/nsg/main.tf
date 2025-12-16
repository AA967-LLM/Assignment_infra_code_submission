resource "azurerm_network_security_group" "this" {
  for_each = var.network_security_groups

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = lookup(each.value, "tags", {})
}

locals {
  nsg_rules = flatten([
    for nsg_key, nsg in var.network_security_groups : [
      for rule in lookup(nsg, "rules", []) : merge(rule, { nsg_key = nsg_key })
    ]
  ])
}

resource "azurerm_network_security_rule" "this" {
  for_each = { for rule in local.nsg_rules : "${rule.nsg_key}.${rule.name}" => rule }

  name                        = each.value.name
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = each.value.source_port_range
  destination_port_range      = each.value.destination_port_range
  source_address_prefix       = each.value.source_address_prefix
  destination_address_prefix  = each.value.destination_address_prefix
  resource_group_name         = var.network_security_groups[each.value.nsg_key].resource_group_name
  network_security_group_name = azurerm_network_security_group.this[each.value.nsg_key].name
  description                 = lookup(each.value, "description", null)
}
