terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.52.0"
    }
  }
}

provider "azurerm" {
    features {}
  subscription_id = "04a8c43e-f44b-492c-96f9-23e67ba4742d"
}