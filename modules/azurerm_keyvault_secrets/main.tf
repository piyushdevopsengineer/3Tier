data "azurerm_key_vault" "keyvault" {
    for_each = var.key_vault_secrets
  name                = each.value.keyvault_name
  resource_group_name = each.value.rg_name
}

output "key_vault_ids" {
  value = {
    for k, v in data.azurerm_key_vault.keyvault:
    k => v.id
  }
}
resource "azurerm_key_vault_secret" "secrets" {
for_each = var.key_vault_secrets
  name         = each.value.secret_name
  value        = each.value.secret_value
  key_vault_id = data.azurerm_key_vault.keyvault[each.key].id
}
