resource "azurerm_servicebus_namespace" "sb" {
  name                = "${var.prefix}-sb"
  location            = var.location
  resource_group_name = var.resource_group
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_servicebus_queue" "ingestion_queue" {
  name         = "ingestion-queue"
  namespace_id = azurerm_servicebus_namespace.sb.id
}

resource "azurerm_redis_cache" "redis" {
  name                = "${var.prefix}-redis"
  location            = var.location
  resource_group_name = var.resource_group
  capacity            = 1
  family              = "C"
  sku_name            = "Standard"
}

resource "azurerm_cosmosdb_account" "cosmos" {
  name                = "${var.prefix}-cosmos"
  location            = var.location
  resource_group_name = var.resource_group
  offer_type          = "Standard"
  kind                = "MongoDB"   # matches your diagram (MongoDB)
  consistency_policy {
    consistency_level = "Session"
  }
  geo_location {
    location          = var.location
    failover_priority = 0
  }
}

resource "azurerm_container_registry" "acr" {
  name                = lower("${var.prefix}acr") # must be lowercase
  resource_group_name = var.resource_group
  location            = var.location
  sku                 = "Standard"
  admin_enabled       = false
  tags                = var.tags
}

resource "azurerm_log_analytics_workspace" "law" {
  name                = "${var.prefix}-law"
  location            = var.location
  resource_group_name = var.resource_group
  sku                 = "PerGB2018"
  retention_in_days   = 30
  tags                = var.tags
}

resource "azurerm_key_vault" "kv" {
  name                        = "${var.prefix}-kv"
  location                    = var.location
  resource_group_name         = var.resource_group
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  sku_name                    = "standard"
  purge_protection_enabled    = false
  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id
    secret_permissions = ["get", "list", "set"]
  }
  tags = var.tags
}

data "azurerm_client_config" "current" {}
