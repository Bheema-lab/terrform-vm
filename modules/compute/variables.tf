variable "vm_name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}

variable "subnet_id" {
  type = string
}

variable "public_ip" {
  type = string
}

variable "common_tags" {
  type = map(string)
}

variable "data_disk_name" {
  type = string
}

variable "vm_data_disk_size_gb" {
  type = number
}

variable "storage_account_tier" {
  type = string
}