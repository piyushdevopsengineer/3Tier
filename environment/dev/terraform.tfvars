rg_name_dev = {
    rg1 = {

    name = "dev001"
    location = "CentralUS"
    managed_by = "piyush"
    tags = {
        environment = "dev"
        owner = "devteam"
    }

    }
    rg2 = {

    name = "dev002"
    location = "CentralIndia"
    tags = {
        environment = "dev"
        owner = "devopsteam"
    }
}
rg3 = {

    name = "dev003"
    location = "EastUS"
    managed_by = "piyush"
  
}
}

vnet_dev = {
    vnet1={
    name              = "dev_vnet"
  location            = "centralus"
  resource_group_name = "dev001"
  address_space       =  ["10.0.0.0/16"]
  subnets             =[{
    subnet_name = "dev_subnet1"
    address_prefixes = ["10.0.1.0/24"]

}]}
}

public_ip_dev = {
    public_ip1={
    pip_name = "devpip1"
    rg_name  = "dev001"
    location            = "centralus"
    allocation_method   = "Static"
    sku                 = "Standard"
}
}

nic_dev = {
nic1={
nic_name = "devnic1"
pip_name = "devpip1"
rg_name = "dev001"
location  = "centralus"
vnet_name = "dev_vnet"
subnet_name = "dev_subnet1"
ip_configuration = [{
    name = "Internal"
    private_ip_address_allocation = "Dynamic"
}]
}
}
key_vault_dev = {
key_vault1={
    key_vault_name = "devkeyvault1"
    location = "centralus"
    rg_name = "dev001"
}
}
key_vault_secrets_dev ={
 secret1={
    secret_name = "vmpass"
    secret_value = "Secure@98754321"
    keyvault_name  = "devkeyvault1"
    rg_name        = "dev001"
}
}

virtual_machine_dev = {
    VM1={
    nic_name = "devnic1"
    rg_name = "dev001"
    key_vault_name = "devkeyvault1"
    secret_name = "vmpass"
    vm_name = "dev_VM"
    location = "centralus"
    size = "Standard_B1s"
    admin_username = "devadmin"
}
}