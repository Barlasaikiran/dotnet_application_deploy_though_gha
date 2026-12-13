terraform {
    backend "azurerm" {
        resource_group_name  = "tfstate"
        storage_account_name = "tfstatestoragegha"
        container_name       = "tfstate"
        key                  = "prod.tfstate"
    }
}