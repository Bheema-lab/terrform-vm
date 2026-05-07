# ============================================
# Global Inputs (used across modules)
# ============================================

variable "environment" {
  type        = string
  description = "Environment name (dev, staging, prod)"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod"
  }
}

variable "organization_name" {
  type        = string
  description = "Short org name (1–8 chars)"

  validation {
    condition     = length(var.organization_name) > 0 && length(var.organization_name) <= 8
    error_message = "Must be 1–8 characters"
  }
}

variable "azure_region" {
  type        = string
  default     = "Canada Central"
}

variable "tenant_id" {
  type        = string
  description = "Azure AD tenant ID for Key Vault access"
}

variable "dotnet_version" {
  type        = string
  description = "Optional .NET version used by app setup"
  default     = "v8.0"
}

variable "app_setup" {
  type        = list(string)
  description = "Optional list of application setup components"
  default     = ["dotnet-runtime", "iis"]
}

variable "webapp_environment" {
  type        = any
  description = "Optional web app configuration per environment"
  default     = {}
}

variable "https_port" {
  type        = number
  description = "Optional HTTPS port for load balancer"
  default     = 443
}

# ============================================
# VM Inputs
# ============================================

variable "vm_size" {
  default = "Standard_B2s"
}

variable "vm_admin_username" {
  default = "azureAdmin"
}

variable "vm_admin_password" {
  type      = string
  sensitive = true
}

# ============================================
# Networking Inputs
# ============================================

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}

variable "app_subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "web_subnet_cidr" {
  default = "10.0.2.0/24"
}

variable "rdp_rule_priority" {
  default = 300
}

variable "rdp_port" {
  default = 3389
}

variable "http_port" {
  default = 80
}

# ============================================
# Storage Inputs
# ============================================

variable "storage_account_tier" {
  default = "Standard"
}

variable "storage_replication_type" {
  default = "LRS"
}

# ============================================
# Database Inputs
# ============================================

variable "sql_admin_username" {
  default = "sqladmin"
}

variable "sql_admin_password" {
  type      = string
  sensitive = true
}

variable "db_client_ip" {
  default = "10.0.17.62"
}

variable "dbapp_environment" {
  type        = any
  description = "DB config per environment"
}

# ============================================
# Common Tags
# ============================================

variable "common_tags" {
  type = map(string)

  default = {
    ManagedBy  = "Terraform"
    CostCenter = "Engineering"
  }
}

# ============================================
# OS Configuration
# ============================================

variable "windows_os_version" {
  type    = string
  default = "2022-Datacenter"
}

# ============================================
# VM Disk
# ============================================

variable "vm_data_disk_size_gb" {
  type    = number
  default = 4
}

# ============================================
# SQL Configuration
# ============================================

variable "sql_collation" {
  type    = string
  default = "SQL_Latin1_General_CP1_CI_AS"
}

variable "sql_license_type" {
  type    = string
  default = "LicenseIncluded"
}

variable "sql_db_max_size_gb" {
  type    = number
  default = 2
}

variable "sql_server_version" {
  type    = string
  default = "12.0"
}

