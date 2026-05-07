output "app_rg_name" {
  value = azurerm_resource_group.appgrp.name
}

output "db_rg_name" {
  value = azurerm_resource_group.db_rg.name
}
