# Virtual Network for Application Infrastructure
# Creates a virtual network with address space 10.0.0.0/16 to host application resources
resource "azurerm_virtual_network" "app_vnet" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.vnet_address_space
  tags                = var.common_tags
}

# Application Subnet
# Subnet for application tier resources (10.0.1.0/24)
resource "azurerm_subnet" "app_subnet" {
  name                 = var.app_subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.app_vnet.name
  address_prefixes     = [var.app_subnet_cidr]
}

# Web Tier Subnet
# Subnet for web tier resources including VMs and web applications (10.0.2.0/24)
resource "azurerm_subnet" "web_subnet" {
  name                 = var.web_subnet_name
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.app_vnet.name
  address_prefixes     = [var.web_subnet_cidr]
}

# Public IP Address for Web Server
# Static public IP to provide consistent external access to the web VM
resource "azurerm_public_ip" "web_pip" {
  name                = var.public_ip_name
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.common_tags
}

# Network Security Group
# Defines security rules for network traffic including RDP access (port 3389)
resource "azurerm_network_security_group" "app_nsg" {
  name                = var.nsg_name
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.common_tags

  security_rule {
    name                       = var.rdp_rule_name
    priority                   = var.rdp_rule_priority
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = tostring(var.rdp_port)
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# NSG Association with Web Subnet
# Associates the network security group with the web subnet to enforce security rules
resource "azurerm_subnet_network_security_group_association" "web_subnet_nsg" {
  subnet_id                 = azurerm_subnet.web_subnet.id
  network_security_group_id = azurerm_network_security_group.app_nsg.id
}

# NSG Association with Application Subnet
# Associates the network security group with the application subnet to enforce security rules
resource "azurerm_subnet_network_security_group_association" "app_subnet_nsg" {
  subnet_id                 = azurerm_subnet.app_subnet.id
  network_security_group_id = azurerm_network_security_group.app_nsg.id
}
