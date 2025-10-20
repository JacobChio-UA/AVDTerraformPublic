resource "azurerm_virtual_desktop_workspace" "workspace" {
  name                = "AVD-WS-${var.poolName}"
  resource_group_name = var.resourceGroupName
  location            = var.location
  friendly_name       = "${var.prefix}${var.poolName}"
  description         = "${var.prefix}${var.poolName}"
  
}

# Create AVD host pool
resource "azurerm_virtual_desktop_host_pool" "pool" {
  resource_group_name      = var.resourceGroupName
  location                 = var.location
  name                     = "AVD-HP-${var.poolName}"
  friendly_name            = var.friendly
  validate_environment     = false
  custom_rdp_properties    = "audiocapturemode:i:1;audiomode:i:0;"
  description              = "${var.friendly}"
  type                     = "Personal"
  load_balancer_type       = "Persistent" #[BreadthFirst DepthFirst]
  personal_desktop_assignment_type = "Automatic"
  start_vm_on_connect = "true"
}

resource "azurerm_virtual_desktop_host_pool_registration_info" "registrationinfo" {
  hostpool_id     = azurerm_virtual_desktop_host_pool.pool.id
  expiration_date = var.registrationInfoTokenExpirationDate
}

# Create AVD DAG
resource "azurerm_virtual_desktop_application_group" "dag" {
  resource_group_name = var.resourceGroupName
  host_pool_id        = azurerm_virtual_desktop_host_pool.pool.id
  location            = var.location
  type                = "Desktop"
  name                = "AVD-DAG-${var.poolName}"
  friendly_name       = "${var.friendly} DAG"
  description         = "${var.friendly} DAG"
  depends_on          = [azurerm_virtual_desktop_host_pool.pool, azurerm_virtual_desktop_workspace.workspace]
}

# Associate Workspace and DAG
resource "azurerm_virtual_desktop_workspace_application_group_association" "ws-dag" {
  application_group_id = azurerm_virtual_desktop_application_group.dag.id
  workspace_id         = azurerm_virtual_desktop_workspace.workspace.id
}

resource "azapi_resource" "weekdays_personal_schedule_root" {
  type      = "Microsoft.DesktopVirtualization/scalingPlans@2023-11-01-preview"
  name      = "AVD-SP-${var.poolName}"
  location  = var.location
  parent_id = var.rsgId
  body = {
    properties = {
      timeZone     = "Eastern Standard Time",
      hostPoolType = "Personal",
      exclusionTag = "Maintenance",
      schedules    = [],
      hostPoolReferences = [
        {
          hostPoolArmPath    = azurerm_virtual_desktop_host_pool.pool.id,
          scalingPlanEnabled = true
        }
      ],
  } }
}

resource "azapi_resource" "weekdays_personal_schedule" {
  type  = "Microsoft.DesktopVirtualization/scalingPlans/personalSchedules@2023-11-01-preview"
  name  = "Weekdays"
  parent_id = azapi_resource.weekdays_personal_schedule_root.id
  body ={
    properties = {
      daysOfWeek = [
        "Monday",
        "Tuesday",
        "Wednesday",
        "Thursday",
        "Friday"
      ]
      rampUpStartTime = {
        hour   = 7,
        minute = 0
      },
      rampUpAutoStartHosts            = "None",
      rampUpStartVMOnConnect          = "Enable",
      rampUpMinutesToWaitOnDisconnect = 45,
      rampUpActionOnDisconnect        = "Hibernate",
      rampUpMinutesToWaitOnLogoff     = 30,
      rampUpActionOnLogoff            = "Hibernate",

      peakStartTime = {
        hour   = 8,
        minute = 0
      },
      peakStartVMOnConnect          = "Enable",
      peakMinutesToWaitOnDisconnect = 60,
      peakActionOnDisconnect        = "Hibernate",
      peakMinutesToWaitOnLogoff     = 60,
      peakActionOnLogoff            = "Hibernate",

      rampDownStartTime = {
        hour   = 16,
        minute = 30
      },
      rampDownStartVMOnConnect          = "Enable",
      rampDownMinutesToWaitOnDisconnect = 45,
      rampDownActionOnDisconnect        = "Hibernate",
      rampDownMinutesToWaitOnLogoff     = 30,
      rampDownActionOnLogoff            = "Hibernate",

      offPeakStartTime = {
        hour   = 17,
        minute = 30
      },
      offPeakStartVMOnConnect          = "Enable",
      offPeakMinutesToWaitOnDisconnect = 20,
      offPeakActionOnDisconnect        = "Hibernate",
      offPeakMinutesToWaitOnLogoff     = 15,
      offPeakActionOnLogoff            = "Hibernate",
    }
  }
}