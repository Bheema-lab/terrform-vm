# ============================================
# SQL Server Outputs
# ============================================

output "sql_server_ids" {
  description = "IDs of all SQL Servers"
  value       = { for k, v in azurerm_mssql_server.sql_server : k => v.id }
}

output "sql_server_names" {
  description = "Names of SQL Servers"
  value       = { for k, v in azurerm_mssql_server.sql_server : k => v.name }
}

output "sql_server_fqdns" {
  description = "Fully qualified domain names of SQL Servers"
  value       = { for k, v in azurerm_mssql_server.sql_server : k => v.fully_qualified_domain_name }
}

# ============================================
# SQL Database Outputs
# ============================================

output "sql_database_ids" {
  description = "IDs of SQL Databases"
  value       = { for k, v in azurerm_mssql_database.sql_database : k => v.id }
}

output "sql_database_names" {
  description = "Names of SQL Databases"
  value       = { for k, v in azurerm_mssql_database.sql_database : k => v.name }
}