# Key Vault for Secrets Management
# Secure vault for storing application secrets and credentials with soft delete and purge protection enabled
resource "azurerm_key_vault" "kv" {
  name                = var.keyvault_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id           = var.tenant_id
  sku_name            = "standard"
  soft_delete_retention_days = 7
  purge_protection_enabled   = true
  tags = var.common_tags
}

