module "resource_groups" {
  source          = "./modules/resource_group"
  resource_groups = var.resource_groups
}

module "network" {
  depends_on       = [module.resource_groups]
  source           = "./modules/network"
  virtual_networks = var.virtual_networks
}

module "nsg" {
  depends_on              = [module.resource_groups]
  source                  = "./modules/nsg"
  network_security_groups = var.network_security_groups
}

module "storage" {
  depends_on       = [module.resource_groups]
  source           = "./modules/storage"
  storage_accounts = var.storage_accounts
}

locals {
  nsg_ids = try(module.nsg.ids, {})
  vm_inputs = {
    for vm_key, vm in var.virtual_machines : vm_key => {
      name                      = vm.name
      location                  = vm.location
      resource_group_name       = vm.resource_group_name
      subnet_id                 = module.network.subnet_ids[vm.virtual_network_key][vm.subnet_key]
      network_security_group_id = try(module.nsg.ids[vm.network_security_group_key], null)
      size                      = vm.size
      admin_username            = vm.admin_username
      ssh_public_key            = vm.ssh_public_key
      os_disk_type              = lookup(vm, "os_disk_type", "Standard_LRS")
      create_public_ip          = lookup(vm, "create_public_ip", false)
      tags                      = lookup(vm, "tags", {})
    }
  }
}

module "compute" {
  depends_on       = [module.network]
  source           = "./modules/compute"
  virtual_machines = local.vm_inputs
}

output "resource_group_ids" {
  value = module.resource_groups.ids
}

output "vnet_ids" {
  value = module.network.vnet_ids
}

output "subnet_ids" {
  value = module.network.subnet_ids
}

output "nsg_ids" {
  value = try(module.nsg.ids, {})
}

output "storage_account_ids" {
  value = module.storage.ids
}

output "vm_ids" {
  value = module.compute.vm_ids
}
