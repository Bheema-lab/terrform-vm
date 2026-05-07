output "lb_id" {
  value = azurerm_lb.lb.id
}

output "backend_pool_id" {
  value = azurerm_lb_backend_address_pool.lb_backend.id
}

output "public_ip_address" {
  value = azurerm_public_ip.lb_pip.ip_address
}
