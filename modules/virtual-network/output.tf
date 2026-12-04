output "vnet_id" {
  description = "Azure virtual network ID"

  value = azurerm_virtual_network.this.id
}

output "vnet_name" {
  description = "Azure virtual network name"

  value = azurerm_virtual_network.this.name
}

output "subnet_ids" {
  description = "Azure subnet IDs"

  value = {
    for key, subnet in azurerm_subnet.this :
    key => subnet.id
  }
}
