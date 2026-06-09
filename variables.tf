

variable "tenant_id" {
  type = string
}

variable "subscription_id" {
  type = string
}

variable "client_id" {
  type = string
}

variable "client_secret" {
  type      = string
  sensitive = true
}

variable "location" {
  type = string
}


variable "resource_tags" {
  description = "Tags to set for all resources"
  type        = map(string)
  default     = {}
}


variable "vnet_address_space" {
  description = "Virtual network address space."
  type        = list(string)
}

variable "aks_subnet_prefixes" {
  description = "Subnet address prefixes for AKS nodes."
  type        = list(string)
}

variable "aks_node_count" {
  description = "Initial number of AKS nodes."
  type        = number
}

variable "aks_vm_size" {
  description = "Virtual machine size for AKS nodes."
  type        = string
}