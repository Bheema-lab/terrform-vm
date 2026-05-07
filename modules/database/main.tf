# SQL Server
# Azure SQL Server (v12.0) hosting application databases with administrator credentials
resource "azurerm_mssql_server" "sql_server" {
  for_each = var.dbapp_environment[var.environment].server

  name                         = each.key
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = var.sql_server_version
  administrator_login          = var.sql_admin_username
  administrator_login_password = var.sql_admin_password
}

# SQL Database
# Application database with SQL_Latin1_General_CP1_CI_AS collation, 2GB max size
resource "azurerm_mssql_database" "sql_database" {
  for_each = var.dbapp_environment[var.environment].server

  name         = each.value.dbname
  server_id    = azurerm_mssql_server.sql_server[each.key].id

  collation    = var.sql_collation
  license_type = var.sql_license_type
  max_size_gb  = var.sql_db_max_size_gb
  sku_name     = each.value.sku

  tags         = var.common_tags
}

# SQL Server Firewall Rule - Client IP
# Allows specific client IP address to connect to the SQL server
resource "azurerm_mssql_firewall_rule" "allow_client_ip" {
  for_each = var.dbapp_environment[var.environment].server

  name      = var.allow_client_ip_rule
  server_id = azurerm_mssql_server.sql_server[each.key].id

  start_ip_address = var.db_client_ip
  end_ip_address   = var.db_client_ip
}

# SQL Server Firewall Rule - Azure Services
# Allows all Azure services to connect to the SQL server
resource "azurerm_mssql_firewall_rule" "allow_azure_services" {
  for_each = var.dbapp_environment[var.environment].server

  name      = var.allow_azure_services_rule
  server_id = azurerm_mssql_server.sql_server[each.key].id

  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}