variable "prefix" {}
variable "location" {}
variable "resource_group" {}
variable "vnet_subnet_id" {}
variable "node_count" { type = number }
variable "node_vm_size" {}
variable "network_plugin" { default = "azure cni" } # azure or kubenet
variable "tags" {
  type = map(string)
}
variable "kubernetes_version" {}
variable "client_id" {}