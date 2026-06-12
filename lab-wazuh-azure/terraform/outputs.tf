output "manager_public_ip" {
  description = "IP publique du Wazuh Manager (acces SSH et dashboard https)"
  value       = azurerm_public_ip.pip["manager"].ip_address
}

output "manager_private_ip" {
  description = "IP privee du Manager (a renseigner pour les agents)"
  value       = azurerm_network_interface.nic["manager"].private_ip_address
}

output "agent_public_ip" {
  description = "IP publique de la VM agent"
  value       = azurerm_public_ip.pip["agent"].ip_address
}
