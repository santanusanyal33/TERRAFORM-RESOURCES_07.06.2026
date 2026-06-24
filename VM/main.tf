resource "azurerm_linux_virtual_machine" "linuxvm" {
  for_each = var.VM

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size

  network_interface_ids = [
    each.value.nic_id
  ]

  admin_username = "santanuVM"

  disable_password_authentication = false
  admin_password                  = "Password@123"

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