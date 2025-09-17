locals {
  prefix   = var.prefix
  location = var.location
  tags     = var.tags
}

module "network" {
  source     = "./modules/network"
  prefix     = local.prefix
  location   = local.location
  vnet_cidr  = var.vnet_cidr
  subnet_cidrs = var.subnet_cidrs
  tags       = local.tags
}

module "platform" {
  source         = "./modules/platform"
  prefix         = local.prefix
  location       = local.location
  resource_group = module.network.rg_name
  tags           = local.tags
}

module "aks" {
  source          = "./modules/aks"
  prefix          = local.prefix
  location        = local.location
  resource_group  = module.network.rg_name
  vnet_subnet_id  = module.network.aks_subnet_id
  node_count      = var.aks_node_count
  node_vm_size    = var.aks_node_vm_size
  network_plugin  = "azure"       # using Azure CNI (pods get VNET IPs). Change to "kubenet" if preferred
  tags            = local.tags
}

module "ingress" {
  source     = "./modules/ingress"
  kubeconfig = module.aks.kubeconfig_raw
  namespace  = "ingress-nginx"
  tags       = local.tags
}
module "cert_manager" {
  source     = "./modules/cert-manager"
  kubeconfig = module.aks.kubeconfig_raw
  namespace  = "cert-manager"
  tags       = local.tags
}

