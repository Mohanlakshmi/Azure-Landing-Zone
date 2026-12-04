variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "location" {
  description = "Primary Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Existing connectivity resource group"
  type        = string
}

variable "hub_vnet_name" {
  description = "Hub virtual network name"
  type        = string
}

variable "hub_address_space" {
  description = "Hub virtual network CIDR ranges"
  type        = list(string)
}

variable "hub_subnets" {
  description = "Hub subnet configurations"

  type = map(object({
    address_prefixes = list(string)
  }))
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}