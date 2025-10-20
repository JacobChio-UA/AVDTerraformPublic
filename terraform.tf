terraform {
  backend "http" {}

  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.10.0"

    }
    azapi = {
      source = "azure/azapi"
      version = "2.0.1"
    }
    azuread = {
      source = "hashicorp/azuread"
      version = "3.0.2"
    }
  }
}
