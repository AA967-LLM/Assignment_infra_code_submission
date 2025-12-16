module "Rg_module" {
  source              = "../azurerm_rg"
  resource_groups     = var.resource_groups
}

module "virtual_networks" {
  depends_on          = [module.Rg_module]
  source              = "../azurerm_VirtualNetwork"
  virtual_networks    = var.virtual_networks
  
}

