# On se raccorde au reseau virtuel et au subnet fournis par le lot Infrastructure & Cloud.
data "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = var.rg_name
}

data "azurerm_subnet" "frontend" {
  name                 = "subnet-frontend"
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  resource_group_name  = var.rg_name
}
