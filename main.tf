terraform {
  required_version = ">= 1.0.0"
}

resource "azurerm_resource_group" "Dummy" {
  name     = "${var.project_name}-rg"
  location = var.location
}
resource "azurerm_virtual_network" "project_vnet" {
  name                = "${var.project_name}-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.Dummy.location
  resource_group_name = azurerm_resource_group.Dummy.name
}
resource "azurerm_subnet" "project_subnet" {
  name                 = "${var.project_name}-subnet"
  resource_group_name  = azurerm_resource_group.Dummy.name
  virtual_network_name = azurerm_virtual_network.project_vnet.name
  address_prefixes     = ["10.0.2.0/24"]
}
resource "azurerm_network_interface" "project_nic" {
  name                = "${var.project_name}-nic"
  location            = azurerm_resource_group.Dummy.location
  resource_group_name = azurerm_resource_group.Dummy.name

  ip_configuration {
    name                          = "testconfiguration1"
    subnet_id                     = azurerm_subnet.project_subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}
resource "azurerm_linux_virtual_machine" "project_vm" {
  name                = "${var.project_name}-vm"
  resource_group_name = azurerm_resource_group.Dummy.name
  location            = azurerm_resource_group.Dummy.location
  # Use a variable so the VM size can be adjusted if a SKU is unavailable in the region
  size                = var.vm_size
  admin_username      = "adminuser"
  network_interface_ids = [
    azurerm_network_interface.project_nic.id,
  ]
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }
  
  # Use a generated SSH key so the VM resource is valid without requiring a user-provided key
  admin_ssh_key {
    username   = "adminuser"
    public_key = tls_private_key.ssh_key.public_key_openssh
  }

}

// Generate an SSH key pair (stored in state) for the VM admin user. This avoids hardcoding a public key.
resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

