variable "vnet"{
    type = map (object({
  name                = string
  location            = string
  resource_group_name = string
  address_space       = list(string)
  subnets             = list(object({     
  subnet_name       = string
  address_prefixes = list(string)
    }))
}
))

}

