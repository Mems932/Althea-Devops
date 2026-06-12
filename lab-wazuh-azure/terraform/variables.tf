variable "location" {
  description = "Region Azure (Suisse)"
  default     = "switzerlandnorth"
}

variable "prefix" {
  description = "Prefixe de nommage des ressources"
  default     = "wazuh-lab"
}

variable "admin_username" {
  description = "Utilisateur administrateur des VMs"
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Chemin vers votre cle publique SSH"
  default     = "~/.ssh/id_rsa.pub"
}

variable "my_ip" {
  description = "Votre IP publique pour autoriser SSH et le dashboard, au format CIDR (ex : 1.2.3.4/32)"
}

variable "manager_size" {
  description = "Taille de la VM Wazuh Manager (tout-en-un, 8 Go conseilles)"
  default     = "Standard_B2ms"
}

variable "agent_size" {
  description = "Taille de la VM agent"
  default     = "Standard_B1ms"
}
