variable "prefix" {}
variable "location" {}
variable "vnet_cidr" {}
variable "subnet_cidrs" {
  type = map(string)
}
variable "tags" {
  type = map(string)
}
