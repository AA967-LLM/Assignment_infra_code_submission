resource "azurerm_storage_account" "this" {
  for_each = var.storage_accounts

  name                            = each.value.name
  location                        = each.value.location
  resource_group_name             = each.value.resource_group_name
  account_tier                    = each.value.account_tier
  account_replication_type        = each.value.replication_type
  allow_nested_items_to_be_public = lookup(each.value, "allow_blob_public_access", false)
  is_hns_enabled                  = lookup(each.value, "is_hns_enabled", false)
  tags                            = lookup(each.value, "tags", {})
}
