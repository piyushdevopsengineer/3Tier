variable "pip"{
    description = "creating public ip for VM"
    type = map (object({
        pip_name            = string
        rg_name             = string
        location            = string
        allocation_method   = string
        sku                 = string
    }))

}