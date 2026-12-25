rgs = {
  rg1 = {
    rg_name  = "rg-jitu-01"
    location = "central india"
  }
}

vnets = {
  vnet1 = {
    vnet_name     = "vnet-jitu-01"
    rg_name       = "rg-jitu-01"
    location      = "central india"
    address_space = ["10.0.0.0/16"]
  }
}

snets = {
  snet1 = {
    snet_name        = "snet-jitu-01"
    rg_name          = "rg-jitu-01"
    vnet_name        = "vnet-jitu-01"
    address_prefixes = ["10.0.1.0/24"]

  }
}

public_ips = {
  pip1 = {
    pip_name          = "pip-jitu-01"
    rg_name           = "rg-jitu-01"
    location          = "central india"
    allocation_method = "Static"
    sku               = "Standard"
  }
}

linux_virtual_machine = {
  vm1 = {
    vm_name                         = "vm-jitu-01"
    nic_name                        = "nic-jitu-01"
    nsg_name                        = "nsg-jitu-01"
    nic_ip_config_name              = "nic-ipconfig-jitu-01"
    pip_name                        = "pip-jitu-01"
    rg_name                         = "rg-jitu-01"
    location                        = "central india"
    snet_name                       = "snet-jitu-01"
    vnet_name                       = "vnet-jitu-01"
    private_ip_address              = "10.0.1.10"
    private_ip_address_version      = "IPv4"
    vm_size                         = "Standard_D2alds_v7"
    admin_username                  = "azureuser"
    admin_password                  = "Jitu@123456789"
    disable_password_authentication = false
    os_disk_name                    = "osdisk-jitu-01"
    os_disk_caching                 = "ReadWrite"
    os_disk_storage_account_type    = "Standard_LRS"
    source_image_publisher          = "Canonical"
    source_image_offer              = "0001-com-ubuntu-server-jammy"
    source_image_sku                = "22_04-lts-gen2"
    source_image_version            = "latest"
  }

}