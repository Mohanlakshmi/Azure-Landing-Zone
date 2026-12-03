resource "azurerm_management_group" "organization" {
  name         = "mg-alz-lab"
  display_name = "Azure Landing Zone Lab"
}

resource "azurerm_management_group" "platform" {
  name         = "mg-alz-platform"
  display_name = "Platform"

  parent_management_group_id = (
    azurerm_management_group.organization.id
  )
}

resource "azurerm_management_group" "landing_zones" {
  name         = "mg-alz-landing-zones"
  display_name = "Landing Zones"

  parent_management_group_id = (
    azurerm_management_group.organization.id
  )
}

resource "azurerm_management_group" "sandbox" {
  name         = "mg-alz-sandbox"
  display_name = "Sandbox"

  parent_management_group_id = (
    azurerm_management_group.organization.id
  )
}