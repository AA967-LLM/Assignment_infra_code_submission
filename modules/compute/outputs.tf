output "vm_ids" {
  description = "Virtual machine IDs keyed by input key"
  value       = { for k, v in azurerm_linux_virtual_machine.this : k => v.id }
}

output "nic_ids" {
  description = "Network interface IDs keyed by input key"
  value       = { for k, v in azurerm_network_interface.this : k => v.id }
}

output "public_ip_ids" {
  description = "Public IP IDs keyed by VM key (only where created)"
  value       = { for k, v in azurerm_public_ip.this : k => v.id }
}
