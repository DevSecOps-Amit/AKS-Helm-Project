# # AzureRM provider
# provider "azurerm" {
#   features {}
# }

# Kubernetes provider - using AKS outputs
provider "kubernetes" {
  host                   = azurerm_kubernetes_cluster.aks.kube_config[0].host
  client_certificate     = base64decode(azurerm_kubernetes_cluster.aks.kube_config[0].client_certificate)
  client_key             = base64decode(azurerm_kubernetes_cluster.aks.kube_config[0].client_key)
  cluster_ca_certificate = base64decode(azurerm_kubernetes_cluster.aks.kube_config[0].cluster_ca_certificate)
}

# Helm provider - also uses AKS credentials
provider "helm" {
  kubernetes = {
    host                   = azurerm_kubernetes_cluster.aks.kube_config[0].host
    client_certificate     = base64decode(azurerm_kubernetes_cluster.aks.kube_config[0].client_certificate)
    client_key             = base64decode(azurerm_kubernetes_cluster.aks.kube_config[0].client_key)
    cluster_ca_certificate = base64decode(azurerm_kubernetes_cluster.aks.kube_config[0].cluster_ca_certificate)
  }
}

# Namespace for ingress
resource "kubernetes_namespace" "ing" {
  metadata {
    name = var.namespace
    labels = {
      app = "ingress-nginx"
    }
  }
}

# Helm release for NGINX ingress controller
resource "helm_release" "nginx_ingress" {
  name       = "ingress-nginx"
  repository = "https://kubernetes.github.io/ingress-nginx"
  chart      = "ingress-nginx"
  namespace  = kubernetes_namespace.ing.metadata[0].name
  version    = "4.0.19" # pick stable version
  values     = [file("${path.module}/values.yaml")]
  depends_on = [kubernetes_namespace.ing]
}
