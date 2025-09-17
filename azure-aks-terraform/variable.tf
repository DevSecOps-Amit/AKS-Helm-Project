variable "prefix" {
  description = "Name prefix for resources"
  type        = string
  default     = "demo"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus"
}

variable "vnet_cidr" {
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidrs" {
  type = map(string)
  default = {
    aks  = "10.0.1.0/24"
    pods = "10.0.2.0/24"
  }
}

variable "aks_node_count" {
  type    = number
  default = 3
}

variable "aks_node_vm_size" {
  type    = string
  default = "Standard_DS2_v2"
}

variable "tags" {
  type = map(string)
  default = {
    Owner = "team-dev"
    Env   = "dev"
  }
}

variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}
