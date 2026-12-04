output "hub_vnet_id" {
  description = "Hub virtual network resource ID"
  value       = module.hub_network.vnet_id
}

output "hub_vnet_name" {
  description = "Hub virtual network name"
  value       = module.hub_network.vnet_name
}

output "hub_subnet_ids" {
  description = "Hub subnet resource IDs"
  value       = module.hub_network.subnet_ids
}