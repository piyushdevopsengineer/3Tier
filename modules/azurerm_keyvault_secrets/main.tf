
resource "azurerm_key_vault_secret" "secrets" {
for_each = var.key_vault_secrets
  name         = each.value.secret_name
  value        = each.value.secret_value
  key_vault_id = var.key_vault_ids[each.value.keyvault_key] 
}
