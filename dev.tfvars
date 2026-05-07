# ============================================
# Development Environment Configuration
# ============================================

environment      = "dev"
organization_name = "orgz"
azure_region     = "Canada Central"
tenant_id        = "fbd7df53-e8e3-4dfc-9f55-503ff10ac4e1" # replace with your actual Azure AD tenant ID (run: az account show --query tenantId)

# VM Configuration
vm_size                = "Standard_D2s_v5"
vm_admin_username      = "azureAdmin"
windows_os_version     = "2022-Datacenter"
vm_data_disk_size_gb   = 4

# Network Configuration
vnet_address_space = ["10.0.0.0/16"]
app_subnet_cidr    = "10.0.1.0/24"
web_subnet_cidr    = "10.0.2.0/24"
http_port          = 80
https_port         = 443
db_client_ip       = "10.0.17.62"

# Storage Configuration
storage_account_tier     = "Standard"
storage_replication_type = "LRS"

# Database Configuration
sql_admin_username = "sqladmin"
sql_server_version = "12.0"
sql_db_max_size_gb = 2

# Application Configuration
dotnet_version = "v8.0"

# RDP Configuration
rdp_rule_priority = 300
rdp_port          = 3389

# Database Environment
dbapp_environment = {
  "dev" = {
    server = {
      "orgzdev001" = {
        dbname = "appdb_dev"
        sku    = "Basic"
      }
    }
  }
}

# Web App Environment
webapp_environment = {
  "dev" = {
    serviceplan = {
      "main" = {
        os_type = "windows"
        sku     = "B1"
      }
    }
    serviceapp = {
      "webapp" = "main"
    }
  }
}

app_setup = ["dotnet-runtime", "iis"]

# Tags
common_tags = {
  Environment = "dev"
  Project     = "MyApp"
  ManagedBy   = "Terraform"
  CostCenter  = "Engineering"
  Owner       = "DevOps Team"
}

sql_admin_password = "P@ssw0rd1234!"
vm_admin_password  = "P@ssw0rd1234!"
