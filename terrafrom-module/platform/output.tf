output "acr_login_server" {
  value = azurerm_container_registry.acr.login_server
}

output "servicebus_namespace_name" {
  value = azurerm_servicebus_namespace.sb.name
}

output "redis_hostname" {
  value = azurerm_redis_cache.redis.hostname
}

output "cosmos_account_endpoint" {
  value = azurerm_cosmosdb_account.cosmos.endpoint
}

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.law.id
}
