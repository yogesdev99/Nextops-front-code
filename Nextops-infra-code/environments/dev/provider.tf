terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.3.0"
    }
  }
  # backend "azurerm" {
  #   resource_group_name  = "rg-Nextops-y"
  #   storage_account_name = "storagetf786Nextops-y"
  #   container_name       = "tfstate"
  #   key                  = "preprod.terraform.tfstate"
  # }
}

provider "azurerm" {
  features {}
}