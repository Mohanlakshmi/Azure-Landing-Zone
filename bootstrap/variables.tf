variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "location" {
  description = "Primary Azure region"
  type        = string
  default     = "South India"
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
}