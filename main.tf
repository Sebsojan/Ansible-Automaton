# 1. Create Resource Group
resource "azurerm_resource_group" "ansible_rg" {
  name     = var.resource_group_name
  location = var.location
}

# 2. Create Virtual Network
resource "azurerm_virtual_network" "ansible_vnet" {
  name                = "vnet-ansible-lab"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.ansible_rg.location
  resource_group_name = azurerm_resource_group.ansible_rg.name
}

# 3. Create Subnet
resource "azurerm_subnet" "ansible_subnet" {
  name                 = "subnet-ansible"
  resource_group_name  = azurerm_resource_group.ansible_rg.name
  virtual_network_name = azurerm_virtual_network.ansible_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

# 4. Create Network Security Group
resource "azurerm_network_security_group" "ansible_nsg" {
  name                = "nsg-ansible-lab"
  location            = var.location
  resource_group_name = azurerm_resource_group.ansible_rg.name

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = var.admin_ip
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-HTTP"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "internet"
    destination_address_prefix = "*"
  }
}
# 5. Generate SSH Key Pair
resource "tls_private_key" "ansible_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}
# 6. Create Public IPs
resource "azurerm_public_ip" "vm_public_ip" {
  count               = length(var.vm_names)
  name                = "${var.vm_names[count.index]}-pip"
  location            = var.location
  resource_group_name = azurerm_resource_group.ansible_rg.name
  allocation_method   = "Static"
  sku                 = "Standard"
}
# 7. Create Network Interfaces
resource "azurerm_network_interface" "vm_nic" {
  count               = length(var.vm_names)
  name                = "${var.vm_names[count.index]}-nic"
  location            = var.location
  resource_group_name = azurerm_resource_group.ansible_rg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.ansible_subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.vm_public_ip[count.index].id
  }
}
# 8. Associate NSG with Network Interfaces
resource "azurerm_network_interface_security_group_association" "nic_nsg" {
  count                     = length(var.vm_names)
  network_interface_id      = azurerm_network_interface.vm_nic[count.index].id
  network_security_group_id = azurerm_network_security_group.ansible_nsg.id
}
# 9. Create Ubuntu Virtual Machines
resource "azurerm_linux_virtual_machine" "vm" {
  count               = length(var.vm_names)
  name                = var.vm_names[count.index]
  resource_group_name = azurerm_resource_group.ansible_rg.name
  location            = azurerm_resource_group.ansible_rg.location
  size                = var.vm_size
  admin_username      = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.vm_nic[count.index].id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = tls_private_key.ansible_key.public_key_openssh
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  disable_password_authentication = true
}