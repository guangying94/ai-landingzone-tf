output "name" {
  description = "Name of the API Management instance"
  value       = azurerm_api_management.main.name
}

output "id" {
  description = "ID of the API Management instance"
  value       = azurerm_api_management.main.id
}

output "gateway_url" {
  description = "Gateway URL of the API Management instance"
  value       = azurerm_api_management.main.gateway_url
}

output "developer_portal_url" {
  description = "Developer portal URL of the API Management instance"
  value       = azurerm_api_management.main.developer_portal_url
}

output "location" {
  description = "Location of the API Management instance"
  value       = azurerm_api_management.main.location
}

output "identity_principal_id" {
  description = "Principal ID of the system assigned managed identity"
  value       = azurerm_api_management.main.identity[0].principal_id
}

output "identity_tenant_id" {
  description = "Tenant ID of the system assigned managed identity"
  value       = azurerm_api_management.main.identity[0].tenant_id
}
