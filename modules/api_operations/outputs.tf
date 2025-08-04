# Azure OpenAI API outputs
output "openai_api_name" {
  description = "Name of the Azure OpenAI API"
  value       = azurerm_api_management_api.azure_openai_api.name
}

output "openai_api_id" {
  description = "ID of the Azure OpenAI API"
  value       = azurerm_api_management_api.azure_openai_api.id
}

output "openai_api_path" {
  description = "Path of the Azure OpenAI API"
  value       = azurerm_api_management_api.azure_openai_api.path
}

output "product_id" {
  description = "ID of the created product"
  value       = azurerm_api_management_product.openai_product.id
}

output "product_name" {
  description = "Name of the created product"
  value       = azurerm_api_management_product.openai_product.display_name
}

output "subscription_id" {
  description = "ID of the created subscription"
  value       = azurerm_api_management_subscription.openai_subscription.id
}

output "subscription_primary_key" {
  description = "Primary subscription key"
  value       = azurerm_api_management_subscription.openai_subscription.primary_key
  sensitive   = true
}

output "subscription_secondary_key" {
  description = "Secondary subscription key"
  value       = azurerm_api_management_subscription.openai_subscription.secondary_key
  sensitive   = true
}
