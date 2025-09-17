variable "kubeconfig" {
  description = "Raw kubeconfig content"
  type        = string
  sensitive   = true
}

variable "namespace" {
  description = "namespace for ingress controller"
  type        = string
  default     = "ingress-nginx"
}

variable "tags" {
  type = map(string)
}
