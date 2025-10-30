module "avm-res-resources-resourcegroup" {
  source   = "Azure/avm-res-resources-resourcegroup/azurerm"
  version  = "0.2.1"
  location = var.location
  name     = var.rg_name
}

module "vnet" {
  source        = "Azure/avm-res-network-virtualnetwork/azurerm"
  version       = "0.15.0"
  location      = var.location
  name          = var.vnet_name
  parent_id     = module.avm-res-resources-resourcegroup.resource_id
  address_space = ["10.0.0.0/16"]
}