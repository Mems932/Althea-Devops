# Identique a la production, seule la region change (variable location).
module "network" {
  source    = "../../modules/network"
  vnet_name = var.vnet_name
  rg_name   = var.rg_name
}

module "apache" {
  source     = "../../modules/apache-vm"
  rg_name    = var.rg_name
  location   = var.location
  admin_user = var.admin_user
  subnet_id  = module.network.subnet_frontend_id
}

module "appgw" {
  source   = "../../modules/application-gateway"
  rg_name  = var.rg_name
  location = var.location
}
