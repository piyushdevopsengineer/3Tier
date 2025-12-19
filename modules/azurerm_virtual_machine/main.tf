# DATA BLOCK : NETWORK INTERFACE
data "azurerm_network_interface" "nic" {
  for_each = var.virtual_machine

  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}


# DATA BLOCK : KEY VAULT
data "azurerm_key_vault" "keyvault" {
  for_each = var.virtual_machine

  name                = each.value.key_vault_name
  resource_group_name = each.value.rg_name
}


# DATA BLOCK : KEY VAULT SECRET
data "azurerm_key_vault_secret" "secrets" {
  for_each = var.virtual_machine

  name         = each.value.secret_name
  key_vault_id = data.azurerm_key_vault.keyvault[each.key].id
}

# LINUX VIRTUAL MACHINE
resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.virtual_machine

  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.size

  admin_username = each.value.admin_username
  admin_password = data.azurerm_key_vault_secret.secrets[each.key].value

  network_interface_ids = [
    data.azurerm_network_interface.nic[each.key].id
  ]

  disable_password_authentication = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}


# OUTPUTS Block
output "network_interface_ids" {
  value = {
    for k, v in data.azurerm_network_interface.nic :
    k => v.id
  }
}

output "vault_uris" {
  value = {
    for k, v in data.azurerm_key_vault.keyvault :
    k => v.vault_uri
  }
}

output "secret_values" {
  value = {
    for k, v in data.azurerm_key_vault_secret.secrets :
    k => v.value
  }
  sensitive = true
}
