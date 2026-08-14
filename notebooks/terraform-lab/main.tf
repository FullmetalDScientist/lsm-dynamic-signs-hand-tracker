resource "azurerm_resource_group" "resource_group" {
  name     = "rg-terraform-learning"
  location = "Mexico Central"

  tags = {
    environment = "lab"
    owner       = "Christopher"
    purpose     = "terraform-learning"
  }
}

resource "azurerm_storage_account" "storage_account" {
  name                     = "chrisstorage2026mx"
  resource_group_name      = azurerm_resource_group.resource_group.name
  location                 = azurerm_resource_group.resource_group.location

  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "lab"
    owner       = "Christopher"
  }
}

resource "azurerm_storage_container" "container" {
  name                 = "myfiles"
  storage_account_id   = azurerm_storage_account.storage_account.id
  container_access_type = "private"
}