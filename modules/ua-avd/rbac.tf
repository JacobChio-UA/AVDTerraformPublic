data "azuread_user" "aadUser" {
  for_each            = toset(var.aadUsers)
  user_principal_name = format("%s", each.key)
}

data "azurerm_role_definition" "role" { # access an existing built-in role
  name = "Virtual Machine Administrator Login"
}

data "azurerm_role_definition" "dagrole" { # access an existing built-in role
  name = "Desktop Virtualization User"
}

resource "azuread_group" "aadGroup" {
  display_name     = var.aadGroupName
  security_enabled = true
}

resource "azuread_group_member" "aadGroupMember" {
  for_each         = data.azuread_user.aadUser
  group_object_id  = azuread_group.aadGroup.object_id
  member_object_id = each.value["object_id"]
}

resource "azurerm_role_assignment" "role" {
  count              = var.rdshCount
  scope              = azurerm_windows_virtual_machine.avd_vm[count.index].id
  principal_id       = azuread_group.aadGroup.object_id
  role_definition_id = var.roleid
}

resource "azurerm_role_assignment" "dagrole" {
  scope              = azurerm_virtual_desktop_application_group.dag.id
  role_definition_id = var.roleid
  principal_id       = azuread_group.aadGroup.object_id
  }