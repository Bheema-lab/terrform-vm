variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "common_tags" { type = map(string) }

variable "dbapp_environment" { type = any }
variable "environment" { type = string }

variable "sql_admin_username" { type = string }
variable "sql_admin_password" { type = string }

variable "db_client_ip" { type = string }

variable "sql_collation" {
  type = string
}

variable "sql_license_type" {
  type = string
}

variable "sql_server_version" {
  type = string
}

variable "sql_db_max_size_gb" {
  type = number
}
variable "allow_client_ip_rule" {
  type = string
}

variable "allow_azure_services_rule" {
  type = string
}
