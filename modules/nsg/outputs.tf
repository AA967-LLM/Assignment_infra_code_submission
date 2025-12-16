output "ids" {
  description = "Network security group IDs keyed by input key"
  value       = { for k, v in azurerm_network_security_group.this : k => v.id }
}

output "names" {
  description = "Network security group names keyed by input key"
  value       = { for k, v in azurerm_network_security_group.this : k => v.name }
}
