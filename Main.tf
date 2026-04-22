resource "azurerm_resource_group" "myrg1" {
  name     = "rg-git"
  location = "Centralindia"
}

resource "azurerm_storage_account" "mystac" {
  name                     = "stcagit"
  location                 = azurerm_resource_group.myrg1.location
  resource_group_name      = azurerm_resource_group.myrg1.name
  account_tier             = "Standard"
  account_replication_type = "LRS"

}
resource "azurerm_storage_container" "myconta" {
  name                  = "contgit"
  storage_account_id    = azurerm_storage_account.mystac.id
  container_access_type = "blob"

}

