variable nic {
    type = map(object({
nic_name = string
location = string
rg_name = string
vnet_name = string
subnet_name = string
pip_name = string
ip_configuration = list (object({
    name                          = string
    private_ip_address_allocation = string
}))
}))
}
variable "subnet_ids" {
  type = map(string)
}
variable "pip_ids" {
  type = map(string)
}
