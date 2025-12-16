variable "virtual_machines" {
  description = "Linux virtual machines with networking"
  type = map(object({
    name                      = string
    location                  = string
    resource_group_name       = string
    subnet_id                 = string
    network_security_group_id = optional(string)
    size                      = string
    admin_username            = string
    ssh_public_key            = string
    os_disk_type              = optional(string, "Standard_LRS")
    create_public_ip          = optional(bool, false)
    tags                      = optional(map(string), {})
  }))
}
