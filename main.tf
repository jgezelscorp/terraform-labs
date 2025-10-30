module "resource_group" {
  source   = "Azure/avm-res-resources-resourcegroup/azurerm"
  version  = "0.2.1"
  location = var.location
  name     = var.rg_name
  tags     = var.tags
}

module "virtual_network" {
  source              = "Azure/avm-res-network-virtualnetwork/azurerm"
  version             = "0.9.2"
  tags                = var.tags
  address_space       = ["10.0.0.0/16"]
  location            = var.location
  resource_group_name = module.resource_group.name
  enable_telemetry    = true
  name                = "vnet-avm-dev-001"
  subnets = {
    private_endpoints = {
      name             = "subnet-private-endpoints"
      address_prefixes = ["10.0.0.0/24"]
    }
  }
}

module "private_dns_zone" {
  source      = "Azure/avm-res-network-privatednszone/azurerm"
  version     = "0.4.0"
  tags        = var.tags
  domain_name = "privatelink.blob.core.windows.net"
  parent_id   = module.resource_group.resource_id
  virtual_network_links = {
    vnetlink1 = {
      name   = "storage-account"
      vnetid = module.virtual_network.resource_id
    }
  }
}

module "storage_account" {
  source              = "Azure/avm-res-storage-storageaccount/azurerm"
  version             = "0.6.3"
  tags                = var.tags
  location            = var.location
  name                = var.saname
  resource_group_name = module.resource_group.name
  containers = {
    demo = {
      name = "terraform"
    }
  }
  private_endpoints = {
    primary = {
      private_dns_zone_resource_ids = [module.private_dns_zone.resource_id]
      subnet_resource_id            = module.virtual_network.subnets["private_endpoints"].resource_id
      subresource_name              = "blob"
    }
  }
}

module "LAW" {
  source              = "Azure/avm-res-operationalinsights-workspace/azurerm"
  version             = "0.4.2"
  name                = var.lawname
  location            = var.location
  resource_group_name = module.resource_group.name
}