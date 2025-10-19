variable project_name {
  type        = string
  default     = "project"
  description = "description"
}

variable "location" {
  type        = string
  description = "Azure region to create resources in"
  default     = "westeurope"
}

variable "subscription_id" {
  type        = string
  description = "Optional: Azure subscription ID to use for provider. If empty, provider will try to infer from environment or CLI auth."
  default     = "c98930f0-5cdd-40c6-9cd6-181d434de58c"
}

variable "vm_size" {
  type        = string
  description = "Size of the VM to create. Change if a SKU is unavailable in your region."
  default     = "Standard_B1ms"
}
