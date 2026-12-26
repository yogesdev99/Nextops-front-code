rgs = {
  rg1 = {
    rg_name     = "rg-Nextops-y"
    rg_location = "Central India"
  }
}

vnets = {
  vnet1 = {
    vnet_name           = "vnet-Nextops-y"
    location            = "Central India"
    resource_group_name = "rg-Nextops-y"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    subnet_name          = "frontend-subnet-Nextops-y"
    resource_group_name  = "rg-Nextops-y"
    virtual_network_name = "vnet-Nextops-y"
    address_prefixes     = ["10.0.1.0/24"]
  }
 # subnet2 = {
    #subnet_name          = "backend-subnet-Nextops-y"
    #resource_group_name  = "rg-Nextops-y"
    #virtual_network_name = "vnet-Nextops-y"
    #address_prefixes     = ["10.0.2.0/24"]
  }
  # subnet3 = {
  #   subnet_name          = "database-subnet-Nextops-y"
  #   resource_group_name  = "rg-Nextops-y"
  #   virtual_network_name = "vnet-Nextops-y"
  #   address_prefixes     = ["10.0.3.0/24"]
  # }


public_ips = {
  pip1 = {
    name                = "pip-frontend-vm-Nextops-y"
    resource_group_name = "rg-Nextops-y"
    location            = "Central India"
    allocation_method   = "Static"
  }
  #pip2 = {
  # name                = "pip-backend-vm-Nextops-y"
  # resource_group_name = "rg-Nextops-y"
  # location            = "Central India"
  # allocation_method   = "Static"
  }
  # pip3 = {
  #   name                = "pip-database-vm-Nextops-y"
  #   resource_group_name = "rg-Nextops-y"
  #   location            = "Central India"
  #   allocation_method   = "Static"
  # }


virtual_machines = {
  vm1 = {
    vm_name              = "frontend-vm-Nextops-y"
    resource_group_name  = "rg-Nextops-y"
    location             = "Central India"
    vm_size              = "Standard_D2s_v5"
    admin_username       = "adminuser"
    admin_password       = "Nokia@123456"
    subnet_name          = "frontend-subnet-Nextops-y"
    virtual_network_name = "vnet-Nextops-y"
    nic_name             = "nic-frontend-vm-Nextops-y"
    public_ip_name       = "pip-frontend-vm-Nextops-y"
    nsg_name             = "nsg-frontend-vm-Nextops-y"
  }
  # vm2 = {
  # vm_name              = "backend-vm-Nextops-y"
  #  resource_group_name  = "rg-Nextops-y"
   # location             = "Central India"
   # vm_size              = "Standard_D2s_v3"
   # admin_username       = "adminuser"
   #  admin_password       = "Nokia@123456"
   # subnet_name          = "backend-subnet-Nextops-y"
   # nic_name             = "nic-backend-vm-Nextops-y"
   # virtual_network_name = "vnet-Nextops-y"
   # public_ip_name       = "pip-backend-vm-Nextops-y"
   # nsg_name             = "nsg-backend-vm-Nextops-y"
  }
  # vm3 = {
  #   vm_name              = "database-vm-Nextops-y"
  #   resource_group_name  = "rg-Nextops-y"
  #   location             = "Central India"
  #   vm_size              = "Standard_D2s_v3"
  #   admin_username       = "adminuser"
  #   admin_password       = "Nokia@123456"
  #   subnet_name          = "database-subnet-Nextops-y"
  #   nic_name             = "nic-database-vm-Nextops-y"
  #   virtual_network_name = "vnet-Nextops-y"
  #   public_ip_name       = "pip-database-vm-Nextops-y"
  #   nsg_name             = "nsg-database-vm-Nextops-y"
  # }



