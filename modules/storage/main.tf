# Storage Account for Application
# Stores application data and scripts with Standard tier LRS replication
resource "azurerm_storage_account" "appstore" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_replication_type
  account_kind             = var.storage_account_kind
  access_tier              = var.storage_account_access_tier
  tags                     = var.common_tags
}

resource "azurerm_storage_container" "scripts" {
  name                 = "scripts"
  storage_account_id   = azurerm_storage_account.appstore.id
}

resource "azurerm_storage_blob" "script01" {
  name                   = "script01.txt"
  storage_account_name   = azurerm_storage_account.appstore.name
  storage_container_name = azurerm_storage_container.scripts.name
  type                   = "Block"
  source                 = "script01.txt"
}