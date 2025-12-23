resource "azurerm_network_interface" "nic" {
    for_each = var.nic
    name = each.value.nic_name
    location = each.value.location
    resource_group_name = each.value.rg_name


 ip_configuration {
    name                          = "Internal"
    subnet_id                     = var.subnet_ids[each.value.subnet_key] 
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.pip_ids[each.key] 
  }
}