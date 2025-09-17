output "ingress_release_name" {
  value = helm_release.nginx_ingress.name
}

output "ingress_controller_service_ip" {
  value = helm_release.nginx_ingress.status[0].load_balancer[0].ingress[0].ip
}

