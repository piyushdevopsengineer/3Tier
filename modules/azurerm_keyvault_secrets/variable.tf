variable "key_vault_secrets" {
 description = "keyvault secrets"
 type = map (object({
    secret_name = string
    secret_value = string
    keyvault_name  = string
    rg_name        = string

 }))

}