locals {
  public_ip_map = {
    for k, v in var.virtual_machines : k => v if lookup(v, "create_public_ip", false)
  }
}

resource "azurerm_public_ip" "this" {
  for_each = local.public_ip_map

  name                = "${each.value.name}-pip"
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = "Dynamic"
  sku                 = "Basic"
  tags                = lookup(each.value, "tags", {})
}

resource "azurerm_network_interface" "this" {
  for_each = var.virtual_machines

  name                = "${each.value.name}-nic"
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = lookup(each.value, "tags", {})

  ip_configuration {
    name                          = "primary"
    subnet_id                     = each.value.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = contains(keys(azurerm_public_ip.this), each.key) ? azurerm_public_ip.this[each.key].id : null
  }
}

# NSG association (azurerm 4.x requires separate resource)
locals {
  nsg_associations = {
    for k, v in var.virtual_machines : k => v
    if lookup(v, "network_security_group_id", null) != null
  }
}

resource "azurerm_network_interface_security_group_association" "this" {
  for_each = local.nsg_associations

  network_interface_id      = azurerm_network_interface.this[each.key].id
  network_security_group_id = each.value.network_security_group_id
}

resource "azurerm_linux_virtual_machine" "this" {
  for_each = var.virtual_machines

  name                            = each.value.name
  location                        = each.value.location
  resource_group_name             = each.value.resource_group_name
  size                            = each.value.size
  network_interface_ids           = [azurerm_network_interface.this[each.key].id]
  admin_username                  = each.value.admin_username
  disable_password_authentication = true
  tags                            = lookup(each.value, "tags", {})

  admin_ssh_key {
    username   = each.value.admin_username
    public_key = each.value.ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = lookup(each.value, "os_disk_type", "Standard_LRS")
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
