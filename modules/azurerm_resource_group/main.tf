resource "azurerm_resource_group" "rg1" { 
  for_each = var.rg_name
  name     = each.value.name
  location = each.value.location
  managed_by = each.value.managed_by
  tags = lookup (each.value,"tags" , null) #used lookup if we not provide value then it will not through
  
}
