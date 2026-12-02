variable "resource_group_name" {
  default = "rg-ansible-lab"
}

variable "location" {
  default = "Central India"
}

variable "vm_size" {
  default = "Standard_B1s"
}

variable "admin_username" {
  default = "azureuser"
}

variable "vm_names" {
  default = ["master2", "slave1", "slave2"]
}

variable "admin_ip" {
  description = "Public IP allowed to access VMs through SSH"
  type        = string
}