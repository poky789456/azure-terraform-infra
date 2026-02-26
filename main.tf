

terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.80"
    }
  }
}

provider "azurerm" {
  features {}
}

locals {
  environment = terraform.workspace

  vm_size = {
    default = "Standard_D2s_v3"
    dev     = "Standard_D2s_v3"
    prod    = "Standard_D2s_v3"
  }

  vnet_cidr = {
    default = "10.0.0.0/16"
    dev     = "10.0.0.0/16"
    prod    = "10.1.0.0/16"
  }

  subnet_cidr = {
    default = "10.0.1.0/24"
    dev     = "10.0.1.0/24"
    prod    = "10.1.1.0/24"
  }

  common_tags = {
    env     = local.environment
    project = var.project_name
    owner   = var.owner
  }
}

module "network" {
  source = "./modules/network"

  environment         = local.environment
  location            = var.location
  project_name        = var.project_name
  vnet_address_space  = [local.vnet_cidr[local.environment]]
  subnet_address_prefixes = [local.subnet_cidr[local.environment]]
  allowed_ssh_ip      = var.allowed_ssh_ip
  tags                = local.common_tags
}

module "compute" {
  source = "./modules/compute"

  environment         = local.environment
  location            = var.location
  project_name        = var.project_name
  resource_group_name = module.network.resource_group_name
  nic_id              = module.network.nic_id
  vm_size             = local.vm_size[local.environment]
  admin_username      = var.admin_username
  ssh_public_key_path = var.ssh_public_key_path
  tags                = local.common_tags
}
