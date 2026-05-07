variable "resource_group_name" { type = string }
variable "location" { type = string }

variable "vnet_name" { type = string }
variable "vnet_address_space" { type = list(string) }

variable "app_subnet_name" { type = string }
variable "web_subnet_name" { type = string }

variable "app_subnet_cidr" { type = string }
variable "web_subnet_cidr" { type = string }

variable "common_tags" { type = map(string) }

variable "public_ip_name" { type = string }
variable "nsg_name" { type = string }
variable "rdp_rule_name" { type = string }

variable "rdp_rule_priority" { type = number }
variable "rdp_port" { type = number }
