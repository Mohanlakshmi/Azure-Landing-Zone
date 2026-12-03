locals {
  resource_groups = {
    connectivity = "rg-platform-connectivity"
    management   = "rg-platform-management"
    nonprod      = "rg-integration-nonprod"
    prod         = "rg-integration-prod"
    tfstate      = "rg-terraform-state"
  }
}

resource "azurerm_resource_group" "this" {
  for_each = local.resource_groups

  name     = each.value
  location = var.location

  tags = merge(var.tags, {
    Purpose = each.key
  })
}
