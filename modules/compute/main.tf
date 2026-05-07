# Network Interface for Web Server
# Primary network interface for the web VM with Dynamic IP allocation and public IP association
resource "azurerm_network_interface" "nic" {
  name                = "${var.vm_name}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "primary"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.public_ip
  }
}

# Windows Virtual Machine for Web Server
# Windows Server 2022 VM with Standard_B2s size running web services
resource "azurerm_windows_virtual_machine" "vm" {
  name                = var.vm_name
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password

  network_interface_ids = [
    azurerm_network_interface.nic.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-Datacenter"
    version   = "latest"
  }
}

# Data Disk for Web Server
# 4GB managed data disk for additional storage on the web VM
resource "azurerm_managed_disk" "web_data_disk" {
  name                 = var.data_disk_name
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = "${var.storage_account_tier}_LRS"
  create_option        = "Empty"
  disk_size_gb         = var.vm_data_disk_size_gb
  tags                 = var.common_tags
}

# Data Disk Attachment
# Attaches the data disk to the web VM at LUN 0 with ReadWrite caching
resource "azurerm_virtual_machine_data_disk_attachment" "web_data_disk_attach" {
  managed_disk_id    = azurerm_managed_disk.web_data_disk.id
  virtual_machine_id = azurerm_windows_virtual_machine.vm.id
  lun                = 0
  caching            = "ReadWrite"
}