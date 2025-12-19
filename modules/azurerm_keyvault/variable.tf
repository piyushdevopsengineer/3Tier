variable "key_vault" {
    description = "keyvault"
    type =  map (object({
    key_vault_name = string
    location = string
    rg_name = string

}))
}