
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "common_tags" { type = map(string) }

variable "tenant_id" { type = string }
variable "keyvault_name" { type = string }