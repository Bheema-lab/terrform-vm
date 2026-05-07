
################################################################################
#                                                                              #
# FILE: main.tf                                                               #
#                                                                              #
# PURPOSE:                                                                    #
# This file defines the core infrastructure resources for a multi-tier Azure  #
# application deployment. It orchestrates the provisioning of all primary    #
# compute, networking, storage, database, and security resources required    #
# for the application environment.                                           #
#                                                                              #
# KEY COMPONENTS:                                                            #
# ├── Resource Groups                                                         #
# │   ├── Application Resource Group (appgrp): Houses web, network, storage  #
# │   └── Database Resource Group (db_rg): Dedicated database infrastructure #
# ├── Networking Infrastructure                                              #
# │   ├── Virtual Network with address space 10.0.0.0/16                    #
# │   ├── Application Subnet (10.0.1.0/24)                                  #
# │   ├── Web Tier Subnet (10.0.2.0/24)                                     #
# │   ├── Network Security Groups with firewall rules (RDP: port 3389)      #
# │   └── Public IP addresses for external access                            #
# ├── Compute Resources                                                       #
# │   ├── Windows Server 2022 VM (Standard_B2s) for web services            #
# │   ├── Managed data disk (4GB) attached to web VM                         #
# │   └── Network interfaces with dynamic IP allocation                      #
# ├── Storage                                                                 #
# │   ├── Azure Storage Account (LRS replication)                           #
# │   ├── Storage Container for scripts                                      #
# │   └── Storage Blob for application scripts                               #
# ├── Database Services                                                       #
# │   ├── Azure SQL Server (v12.0) with multi-environment support          #
# │   ├── SQL Databases with configurable SKUs                             #
# │   └── SQL Firewall rules (client IP and Azure services access)         #
# ├── Security & Secrets Management                                          #
# │   └── Azure Key Vault with soft delete and purge protection enabled     #
# └── Load Balancing                                                         #
#     ├── Azure Standard Load Balancer                                       #
#     ├── Backend address pool for traffic distribution                      #
#     ├── Health probes (TCP port 80)                                       #
#     └── Load balancing rules (HTTP traffic routing)                       #
#                                                                              #
# DEPENDENCIES:                                                               #
# - Variables defined in variables.tf                                         #
# - Local values defined in locals.tf                                         #
# - Terraform provider configuration in terraform.tf                         #
# - Environment-specific values in env/*.tfvars files                        #
#                                                                              #
# OUTPUTS:                                                                    #
# This file works in conjunction with output.tf to expose resource IDs,      #
# connection strings, IP addresses, and other critical infrastructure        #
# details for downstream use and monitoring.                                 #
#                                                                              #
################################################################################

module "rg" {
  source = "./modules/resource_group"

  rg_app_name  = local.rg_app_name
  rg_db_name   = local.rg_db_name
  azure_region = local.azure_region
  common_tags  = local.common_tags
}

module "network" {
  source = "./modules/network"

  resource_group_name = module.rg.app_rg_name
  location            = local.azure_region
  common_tags         = local.common_tags

  vnet_name           = local.vnet_name
  vnet_address_space  = local.vnet_address_space

  app_subnet_name     = local.app_subnet_name
  web_subnet_name     = local.web_subnet_name

  app_subnet_cidr     = local.app_subnet_cidr
  web_subnet_cidr     = local.web_subnet_cidr

  public_ip_name      = local.public_ip_name
  nsg_name            = local.nsg_name
  rdp_rule_name       = local.rdp_rule_name

  rdp_rule_priority   = var.rdp_rule_priority
  rdp_port            = var.rdp_port
}


module "storage" {
  source = "./modules/storage"

  resource_group_name = module.rg.app_rg_name
  location            = local.azure_region
  common_tags         = local.common_tags

  storage_account_name       = local.storage_account_name
  storage_account_tier       = local.storage_account_tier
  storage_replication_type   = local.storage_replication_type
  storage_account_kind       = local.storage_account_kind
  storage_account_access_tier = local.storage_account_access_tier
}

module "compute" {
  source = "./modules/compute"

  resource_group_name = module.rg.app_rg_name
  location            = local.azure_region
  common_tags         = local.common_tags

  vm_name           = local.web_vm_name
  vm_size           = local.vm_size
  admin_username    = local.vm_admin_username
  admin_password    = var.vm_admin_password

  subnet_id         = module.network.web_subnet_id
  public_ip         = module.network.public_ip_id

  data_disk_name           = local.web_data_disk_name
  vm_data_disk_size_gb     = var.vm_data_disk_size_gb
  storage_account_tier     = var.storage_account_tier
}


module "database" {
  source = "./modules/database"

  resource_group_name = module.rg.db_rg_name
  location            = local.azure_region
  common_tags         = local.common_tags
  dbapp_environment   = var.dbapp_environment
  environment         = var.environment

  sql_admin_username  = var.sql_admin_username
  sql_admin_password  = var.sql_admin_password
  db_client_ip        = var.db_client_ip

  sql_server_version  = var.sql_server_version
  sql_collation       = var.sql_collation
  sql_license_type    = var.sql_license_type
  sql_db_max_size_gb  = var.sql_db_max_size_gb

  allow_client_ip_rule      = local.allow_client_ip_rule
  allow_azure_services_rule = local.allow_azure_services_rule
}


module "security" {
  source = "./modules/security"

  resource_group_name = module.rg.app_rg_name
  location            = local.azure_region
  common_tags         = local.common_tags

  tenant_id           = var.tenant_id
  keyvault_name       = local.keyvault_name
}

module "loadbalancer" {
  source = "./modules/loadbalancer"

  resource_group_name = module.rg.app_rg_name
  location            = local.azure_region
  common_tags         = local.common_tags

  lb_name              = local.lb_name
  lb_public_ip_name    = local.lb_public_ip_name
  lb_backend_pool_name = local.lb_backend_pool_name
  lb_probe_name        = local.lb_probe_name
  lb_rule_name         = local.lb_rule_name

  http_port            = var.http_port
}