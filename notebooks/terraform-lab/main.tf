resource "azurerm_resource_group" "resource_group" {
  name     = "rg-terraform-learning"
  location = "Mexico Central"

  tags = {
    environment = "lab"
    owner       = "Christopher"
    purpose     = "terraform-learning"
  }
}

module "storage" {
  source = "./modules/storage"

  storage_name       = "chrisstorage2026mx"
  resource_group_name = azurerm_resource_group.resource_group.name
  location            = azurerm_resource_group.resource_group.location
}

module "container" {
  source = "./modules/container"

  container_name    = "myfiles"
  storage_account_id = module.storage.storage_account_id
}