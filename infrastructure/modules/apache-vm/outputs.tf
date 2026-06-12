output "nic_ids" {
  value = azurerm_network_interface.app[*].id
}

output "private_ips" {
  value = azurerm_network_interface.app[*].private_ip_address
}
