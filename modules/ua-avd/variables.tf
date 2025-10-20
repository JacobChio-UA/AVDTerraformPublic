variable "poolName" {
    type = string
    description = "Name of the created AVD resource. Will be prefixed with AVD-RS- where rs is the type of resource."
}
variable "prefix" {
    type = string
    description = "VM Name, will be postfixed with a digit. ex A value of AVD-COMPUTER would create machines in this pools name AVD-COMPUTER-x"
}
variable "friendly" {
    type = string
    description = "A friendly name of the pool users will see"
}
variable "registrationInfoTokenExpirationDate" {
    type = string
    description = "an RFC3339Time after deployment time that will be used on deployment. Will need to be updated on deployment of new vms."
}
variable "resourceGroupName" {
    type = string
    description = "Name of a resource group that has already been created"
}
variable "location" {
    type = string
    description = "azure location of the resources and resource group e.g. centralus"
}
variable "subnetid" {
  type = string
  description = "subnet id of a azure subnet, should have multiple slashes"
}
variable "rdshCount" {
  type = number
  default = 1
}
variable "vmSize" {
  type = string
}
variable "sourceImageReference" {
  type = string
}
variable "localAdminPassword" {
  type = string
  sensitive = true
}
variable "localAdminUsername" {
  type = string
  sensitive = true
}
variable "domainName" {
  type = string
  description = "AD domain name example.net"
}
variable "ouPath" {
  type = string
  description = "should be an ldap OU path that the account has permission to create and manager machine accounts in"
}
variable "domainPassword" {
  type = string
  sensitive = true
}
variable "domainUserUpn" {
  type = string
}
variable "aadUsers" {
  description = "AVD users"
  default = [
    "example@uakron.edu"
  ]
}
variable "aadGroupName" {
  type        = string
  default     = "AVDUsers"
  description = "Azure Active Directory Group for AVD users"
}
variable "rsgId" {
  type = string
}
variable "roleid"{
  type = string
  description = "full ruleid path in azure, not just the guid, but the entire path. Should have multiple slashes."
}