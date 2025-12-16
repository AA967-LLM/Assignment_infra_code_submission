variable "tenant_id" {
  description = "Azure AD tenant ID"
  type        = string
}

variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "client_id" {
  description = "Service principal application/client ID"
  type        = string
}

variable "client_secret" {
  description = "Service principal client secret"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default     = {}
}

variable "resource_groups" {
  description = "Resource groups to create"
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "virtual_networks" {
  description = "Virtual networks and subnets"
  type = map(object({
    name                = string
    address_space       = list(string)
    location            = string
    resource_group_name = string
    subnets = map(object({
      address_prefixes = list(string)
    }))
    tags = optional(map(string), {})
  }))
}

variable "network_security_groups" {
  description = "Network security groups with rules"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    rules = list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
      description                = optional(string)
    }))
    tags = optional(map(string), {})
  }))
  default = {}
}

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
  default = {}
}

variable "virtual_machines" {
  description = "Linux virtual machines"
  type = map(object({
    name                         = string
    location                     = string
    resource_group_name          = string
    virtual_network_key          = string
    subnet_key                   = string
    network_security_group_key   = optional(string)
    size                         = string
    admin_username               = string
    ssh_public_key               = string
    os_disk_type                 = optional(string, "Standard_LRS")
    create_public_ip             = optional(bool, false)
    tags                         = optional(map(string), {})
  }))
  default = {}
}
