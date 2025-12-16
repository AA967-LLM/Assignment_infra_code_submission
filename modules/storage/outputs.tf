output "ids" {
  description = "Storage account IDs keyed by input key"
  value       = { for k, v in azurerm_storage_account.this : k => v.id }
}

output "names" {
  description = "Storage account names keyed by input key"
  value       = { for k, v in azurerm_storage_account.this : k => v.name }
}
