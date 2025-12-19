variable "virtual_machine"{
    description = "linux virtual machine"
    type = map (object({
    nic_name = string
    rg_name = string
    key_vault_name = string
    secret_name = string
    vm_name = string
    location = string
    size = string
    admin_username = string
}))
}
