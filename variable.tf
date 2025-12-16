variable "nic_configs" {
  description = "A map of NIC and VM configurations"
  type = map(object({
    location            = string
    resource_group_name = string
    subnet_id           = string
    size                = string
    admin_username      = string
    #ssh_public_key      = string
    name                = string
    virtual_network_name = string
    subnet_name         = string
  }))
  
}