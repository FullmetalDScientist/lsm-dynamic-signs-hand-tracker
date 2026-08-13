terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "lab" {
  name     = "rg-chris-first-terraform"
  location = "eastus"
}

resource "azurerm_storage_account" "lab" {
  name                     = "chrisstorage2026abc"
  resource_group_name      = azurerm_resource_group.lab.name
  location                 = azurerm_resource_group.lab.location

  account_tier             = "Standard"
  account_replication_type = "LRS"
}