terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "tfstate559818282"
    container_name       = "tfstate"
    key                  = "wing.tfstate"
  }
}
