# Load Balancer Public IP Address
# Static public IP for the Azure Standard Load Balancer frontend
resource "azurerm_public_ip" "lb_pip" {
  name                = var.lb_public_ip_name
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.common_tags
}

# Azure Standard Load Balancer
# Distributes incoming traffic across backend pool members on port 80
resource "azurerm_lb" "lb" {
  name                = var.lb_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
  tags                = var.common_tags

  frontend_ip_configuration {
    name                 = "${var.lb_name}-frontend"
    public_ip_address_id = azurerm_public_ip.lb_pip.id
  }
}

# Load Balancer Backend Address Pool
# Pool of backend resources that receive traffic from the load balancer
resource "azurerm_lb_backend_address_pool" "lb_backend" {
  name            = var.lb_backend_pool_name
  loadbalancer_id = azurerm_lb.lb.id
}

# Load Balancer Health Probe
# TCP probe on port 80 to monitor backend resource health
resource "azurerm_lb_probe" "lb_probe" {
  name            = var.lb_probe_name
  protocol        = "Tcp"
  port            = var.http_port
  loadbalancer_id = azurerm_lb.lb.id
}

# Load Balancer Routing Rule
# Routes incoming traffic on port 80 to backend pool members on port 80
resource "azurerm_lb_rule" "lb_rule" {
  name                           = var.lb_rule_name
  protocol                       = "Tcp"
  frontend_port                  = var.http_port
  backend_port                   = var.http_port
  frontend_ip_configuration_name = azurerm_lb.lb.frontend_ip_configuration[0].name
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.lb_backend.id]
  probe_id                       = azurerm_lb_probe.lb_probe.id
  loadbalancer_id                = azurerm_lb.lb.id
}
