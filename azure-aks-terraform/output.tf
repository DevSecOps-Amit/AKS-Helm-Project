output "resource_group" {
  value = module.network.rg_name
}

output "aks_name" {
  value = module.aks.cluster_name
}

output "kubeconfig" {
  description = "Raw kubeconfig (sensitive)"
  value       = module.aks.kubeconfig_raw
  sensitive   = true
}

output "acr_login_server" {
  value = module.platform.acr_login_server
}

output "servicebus_namespace" {
  value = module.platform.servicebus_namespace_name
}
output "ingress_controller_ip" {
  value = module.ingress.ingress_ip
}