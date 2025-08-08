locals {
  location = "Canada Central"
  tags = {
    Assignment     = "CCGC 5502 Automation Assignment"
    Name           = "hanna.george"
    ExpirationDate = "2025-12-31"
    Environment    = "Learning"
  }
  linux_vms = ["Linuxvm1", "Linuxvm2", "Linuxvm3"]
}

module "rgroup" {
  source   = "./modules/rgroup-n01626469"
  location = local.location
  tags     = local.tags
}

module "network" {
  source   = "./modules/network-n01626469"
  location = local.location
  rg_name  = module.rgroup.resource_group_name
  subnet_id = var.subnet_id
}

module "common" {
  source   = "./modules/common-n01626469"
  location = local.location
  rg_name  = module.rgroup.resource_group_name
  tags     = local.tags
}

module "vmlinux" {
  source              = "./modules/vmlinux-n01626469"
  location            = local.location
  rg_name             = module.rgroup.resource_group_name
  subnet_id           = module.network.subnet_id
  storage_account_uri = "https://${module.common.storage_account_name}.blob.core.windows.net/"
  linux_vm_names      = local.linux_vms
  private_key_path    = "~/.ssh/id_rsa"
  prefix	      = "n01626469"
}

module "vmwindows" {
  source              = "./modules/vmwindows-n01703429"
  location            = local.location
  rg_name             = module.rgroup.resource_group_name
  subnet_id           = module.network.subnet_id
  storage_account_uri = "https://${module.common.storage_account_name}.blob.core.windows.net/"
}

module "datadisk" {
  source   = "./modules/datadisk-n01703429"
  location = local.location
  rg_name  = module.rgroup.resource_group_name
  vm_ids   = concat(
    module.vmlinux.vm_ids,
    [module.vmwindows.vm_id]
  )
}

module "loadbalancer" {
  source            = "./modules/loadbalancer-n01626469"
  location          = local.location
  rg_name           = module.rgroup.resource_group_name
  linux_vm_nic_ids  = module.vmlinux.linux_nic_ids
}

module "database" {
  source          = "./modules/database-n01626469"
  location        = local.location
  rg_name         = module.rgroup.resource_group_name
  subnet_id       = module.network.postgres_subnet_id
  postgres_subnet = module.network.postgres_subnet_id
 # private_dns_zone_id = module.network.private_dns_zone_id

  depends_on = [module.network, module.rgroup]  
}


