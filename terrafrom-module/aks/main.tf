resource "random_string" "suffix" {
  length  = 4
  upper   = false
  special = false
}

resource "azurerm_kubernetes_cluster" "this" {
  name                = "${var.prefix}-aks-${random_string.suffix.result}"
  location            = var.location
  resource_group_name = var.resource_group
  dns_prefix          = "${var.prefix}-aks"

  default_node_pool {
    name            = "agentpool"
    node_count      = var.node_count
    vm_size         = var.node_vm_size
    vnet_subnet_id  = var.vnet_subnet_id
    type = "VirtualMachineScaleSets"
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = var.network_plugin
    load_balancer_sku = "Standard"
  }

  tags = var.tags
}


