#for all three providers, provide credentials of a service prinicpals with permissions to create resources, resource groups, and non priveleged role assignments.
provider "azurerm" {
  features {
  }
  subscription_id            = "changeme"
  environment                = "changeme"
  tenant_id                  = "changeme"
  client_id                  = "changeme"
  client_secret              = "changeme"
  resource_provider_registrations = "none"
}
provider "azapi" {
  subscription_id            = "changeme"
  environment                = "changeme"
  tenant_id                  = "changeme"
  client_id                  = "changeme"
  client_secret              = "changeme"
}
provider "azuread" {
  environment                = "changeme"
  tenant_id                  = "changeme"
  client_id                  = "changeme"
  client_secret              = "changeme"
}