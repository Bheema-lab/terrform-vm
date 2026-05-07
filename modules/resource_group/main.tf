# Primary Resource Group
# This resource group serves as the main container for all application resources
resource "azurerm_resource_group" "appgrp" {
  name     = var.rg_app_name
  location = var.azure_region
  tags     = var.common_tags
}

# Database Resource Group
# Dedicated resource group for database infrastructure and related services
resource "azurerm_resource_group" "db_rg" {
  name     = var.rg_db_name
  location = var.azure_region
  tags     = var.common_tags
}