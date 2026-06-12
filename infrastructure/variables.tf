variable "subscription_id" {
  type = string
}

variable "tenant_id" {
  type = string
}

variable "rg_name" {
  type    = string
  default = "rg-altheasystems-prod"
}

variable "location" {
  type    = string
  default = "francecentral"
}

variable "vnet_name" {
  type    = string
  default = "vnet-altheasystems-prod"
}

variable "admin_user" {
  type    = string
  default = "azureadmin"
}
