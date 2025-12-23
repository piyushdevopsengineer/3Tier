resource "azurerm_virtual_network" "vnet1" {
  for_each = var.vnet
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = each.value.address_space
  
  
  dynamic "subnet" {
    for_each = each.value.subnets
    content {
      name             = subnet.value.subnet_name
      address_prefixes = subnet.value.address_prefixes
    }
  
}
}
output "subnet_ids" {
  value = { for k, v in azurerm_subnet.subnet : k => v.id }
}