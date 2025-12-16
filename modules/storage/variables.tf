variable "storage_accounts" {
  description = "Storage accounts to create"
  type = map(object({
    name                     = string
    location                 = string
    resource_group_name      = string
    account_tier             = string
    replication_type         = string
    allow_blob_public_access = optional(bool, false)
    is_hns_enabled           = optional(bool, false)
    tags                     = optional(map(string), {})
  }))
}
