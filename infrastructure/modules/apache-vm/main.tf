resource "azurerm_network_interface" "app" {
  count               = 2
  name                = "vm-app-${count.index + 1}-nic"
  location            = var.location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "app" {
  count                 = 2
  name                  = "vm-app-${count.index + 1}"
  resource_group_name   = var.rg_name
  location              = var.location
  size                  = "Standard_B2ms"
  admin_username        = var.admin_user
  network_interface_ids = [azurerm_network_interface.app[count.index].id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
