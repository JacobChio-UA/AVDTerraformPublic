
# Create a resource group in central us to store resources
resource "azurerm_resource_group" "RSG" {
  #location is a replacing change, and will delete resources if changed
  location = "centralus"
  #Name is a replacing change, and will delete resources if changed
  name     = "example"
  tags = {
    Department = "Infrastructure"
    Production = "false"
  }
}
module "ua-avd" {
  source = "./modules/ua-avd"
  #this is the name users will normally see
  friendly = "example desktops"
  #this calls the resource group
  resourceGroupName = azurerm_resource_group.RSG.name
  #this determines the location of the resources created
  location = "centralus"
  #local admin of the machines
  localAdminPassword = "changeme"
  localAdminUsername = "changeme"
  #domain user with permissions on the OUs provided
  domainPassword = "changeme"
  domainUserUpn = "changeme"
  #domain to join
  domainName = "changeme"
  #OU to join
  ouPath = "changeme"
  #prefix of resources and machines
  prefix = "changeme"
  #name of the pool
  poolName = "changeme"
  #set this to a date in the future to create new machines, if not, it will fail. do not set it farther than two weeks, or it will faiil
  registrationInfoTokenExpirationDate = "2025-05-23T00:00:00Z"
  #subnet it retrieved from azure of the subnet the machines should connect to
  subnetid =  "changeme"
  #source image to create vms
  sourceImageReference = "win11-24h2-ent" 
  #size of vms
  vmSize = "Standard_D4as_v5"
  #count of machines. increasing this will build new machines
  rdshCount = "7"
  #Name of the aad group created to store users
  aadGroupName = "changeme"
  #list of users
  aadUsers = [
  "changeme@uakron.edu",
  "changeme@uakron.edu",
  "changeme@uakron.edu",
  "changeme@uakron.edu",
  "changeme@uakron.edu",
  "changeme@uakron.edu"
  ]
  #reference to the id of the resource group
  rsgId = azurerm_resource_group.RSG.id
  roleid = ""
}