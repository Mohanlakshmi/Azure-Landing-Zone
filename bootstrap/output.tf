output "resource_group_names" {
  description = "Created resource groups"

  value = {
    for key, rg in azurerm_resource_group.this :
    key => rg.name
  }
}

output "resource_group_ids" {
  description = "Azure resource group IDs"

  value = {
    for key, rg in azurerm_resource_group.this :
    key => rg.id
  }
}