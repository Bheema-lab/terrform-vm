variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "common_tags" { type = map(string) }

variable "lb_name" { type = string }
variable "lb_public_ip_name" { type = string }

variable "lb_backend_pool_name" { type = string }
variable "lb_probe_name" { type = string }
variable "lb_rule_name" { type = string }

variable "http_port" { type = number }
