module "resource_group" {
source = "../../modules/azurerm_resource_group"
rg_name = var.rg_name_dev
}

module "virtual_network" {
depends_on = [module.resource_group]
 source= "../../modules/azurerm_virtual_network"
 vnet = var.vnet_dev
 }
 
 module "public_ip" {
 depends_on = [module.virtual_network]
 source = "../../modules/azurerm_public_ip"
  pip = var.public_ip_dev
}

module "nic" {
depends_on = [ module.virtual_network]
source ="../../modules/azurerm_network_interface"
nic = var.nic_dev
subnet_ids = module.vnet.subnet_ids
pip_ids    = module.pip.pip_ids
}

module "keyvault" {
depends_on = [module.resource_group]
source = "../../modules/azurerm_keyvault"
key_vault = var.key_vault_dev
}

module "keyvault_secrets" {
depends_on = [module.keyvault]
source = "../../modules/azurerm_keyvault_secrets"
key_vault_ids = module.keyvault.key_vault_ids
key_vault_secrets = var.key_vault_secrets_dev
}

module "VM"{
depends_on = [module.resource_group]
source = "../../modules/azurerm_virtual_machine"
virtual_machine = var.virtual_machine_dev
}