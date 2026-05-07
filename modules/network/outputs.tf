output "web_subnet_id" {
  value = azurerm_subnet.web_subnet.id
}

output "app_subnet_id" {
  value = azurerm_subnet.app_subnet.id
}

output "public_ip_id" {
  value = azurerm_public_ip.web_pip.id
}
