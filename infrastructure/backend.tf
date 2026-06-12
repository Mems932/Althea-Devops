terraform {
  backend "azurerm" {
    resource_group_name  = "rg-altheasystems-tfstate"
    storage_account_name = "staltheasystemstf"
    container_name       = "tfstate"
    key                  = "devops.terraform.tfstate"
  }
}
