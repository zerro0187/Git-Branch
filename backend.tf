terraform {
  backend "azurerm" {
    resource_group_name  = "rg-git"
    storage_account_name = "stcagit"
    container_name       = "contgit"
    key                  = "git.tfstate"
  }
}