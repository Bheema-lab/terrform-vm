locals {
  resource_prefix = "${var.organization_name}-${var.environment}"

  azure_region = var.azure_region
  common_tags  = var.common_tags

  rg_app_name = "${local.resource_prefix}-app-rg"
  rg_db_name  = "${local.resource_prefix}-db-rg"

  vnet_name        = "${local.resource_prefix}-vnet"
  app_subnet_name  = "${local.resource_prefix}-app-subnet"
  web_subnet_name  = "${local.resource_prefix}-web-subnet"

  network_interface_name = "${local.resource_prefix}-nic"
  public_ip_name         = "${local.resource_prefix}-pip"

  vm_size           = var.vm_size
  vm_admin_username = var.vm_admin_username
  sql_server_version = var.sql_server_version

  web_vm_name         = "${local.resource_prefix}-vm"
  web_data_disk_name  = "${local.resource_prefix}-disk"


  storage_account_name       = lower(replace("${local.resource_prefix}store", "-", ""))
  storage_account_tier       = var.storage_account_tier
  storage_replication_type   = var.storage_replication_type
  storage_account_kind       = "StorageV2"
  storage_account_access_tier = "Hot"

  vnet_address_space = var.vnet_address_space
  app_subnet_cidr    = var.app_subnet_cidr
  web_subnet_cidr    = var.web_subnet_cidr

  rdp_port      = var.rdp_port
  rdp_rule_name = "Allow-RDP"

  nsg_name = "${local.resource_prefix}-nsg"

  windows_os_publisher = "MicrosoftWindowsServer"
  windows_os_offer     = "WindowsServer"
  windows_os_sku       = var.windows_os_version
  windows_os_version   = "latest"

  vm_data_disk_size_gb = var.vm_data_disk_size_gb

  sql_server_name    =  "${local.resource_prefix}-sql"
  sql_collation      = var.sql_collation
  sql_license_type   = var.sql_license_type
  sql_db_max_size_gb = var.sql_db_max_size_gb

  keyvault_name = "${local.resource_prefix}-kv"

  allow_client_ip_rule      = "AllowClientIP"
  allow_azure_services_rule = "AllowAzureServices"

  lb_name              = "${local.resource_prefix}-lb"
  lb_public_ip_name    = "${local.resource_prefix}-lb-pip"
  lb_backend_pool_name = "backendpool"
  lb_probe_name        = "healthprobe"
  lb_rule_name         = "httprule"

  http_port = var.http_port
}

