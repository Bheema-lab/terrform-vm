variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "common_tags" { type = map(string) }

variable "storage_account_name" { type = string }
variable "storage_account_tier" { type = string }
variable "storage_replication_type" { type = string }
variable "storage_account_kind" { type = string }
variable "storage_account_access_tier" { type = string }
