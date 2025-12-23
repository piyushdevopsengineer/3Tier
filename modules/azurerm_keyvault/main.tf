data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "keyvault" {
  for_each = var.key_vault
  name                        = each.value.key_vault_name
  location                    = each.value.location
  resource_group_name         = each.value.rg_name
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false
  sku_name = "standard"

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get", "List"
    ]

    secret_permissions = [
      "Get",
      "List",
      "Set",
      "Purge",
      "Backup",
      "Delete",
      "Restore",
      "Recover"
    ]

    storage_permissions = [
      "Get","Set","List"
    ]
  }
}
output "key_vault_ids" {
  value = { for k, v in azurerm_key_vault.keyvault : k => v.id }
}
