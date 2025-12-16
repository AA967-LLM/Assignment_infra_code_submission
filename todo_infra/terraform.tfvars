resource_groups = {
  Rg1 = {
    rg_name  = "ResourceGroupOne"
    location = "East US"
  }
  Rg2 = {
    rg_name  = "ResourceGroupTwo"
    location = "West US"
  }
}

virtual_networks = {
  vnet1 = {
    vnet_name       = "VNet-One"
    address_space   = ["10.0.0.0/16"]
    location        = "East US"
    rg_name         = "ResourceGroupOne"
    subnet = {
      Subnet1 = {
        subnet_name      = "Subnet-1"
        address_prefixes = ["10.0.1.0/24"]}
      Subnet2 = {                 
        subnet_name      = "Subnet-2"
        address_prefixes = ["10.0.2.0/24"]
      }
    }
  }
}
#   VNet2 = {
#     vnet_name       = "VNet-Two"
#     address_space   = ["192.168.0.0/16"]
#     location        = "West US"
#     rg_name         = "ResourceGroupTwo"
#     subnets = [
#       {
#         subnet_name      = "Subnet-A"
#         address_prefixes = ["192.168.1.0/24"]
#       },
#       {
#         subnet_name      = "Subnet-B"
#         address_prefixes = ["192.168.2.0/24"]
#       }
#     ]
#   }
# }