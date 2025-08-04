# Output values
output "resource_group_name" {
  description = "Name of the created resource group"
  value       = module.resource_group.name
}

output "api_management_name" {
  description = "Name of the API Management instance"
  value       = module.api_management.name
}

output "api_management_gateway_url" {
  description = "Gateway URL of the API Management instance"
  value       = module.api_management.gateway_url
}

output "api_management_developer_portal_url" {
  description = "Developer portal URL of the API Management instance"
  value       = module.api_management.developer_portal_url
}

output "api_management_identity_principal_id" {
  description = "Principal ID of the API Management system assigned managed identity"
  value       = module.api_management.identity_principal_id
}

output "api_management_identity_tenant_id" {
  description = "Tenant ID of the API Management system assigned managed identity"
  value       = module.api_management.identity_tenant_id
}

# Azure OpenAI API outputs
output "openai_api_name" {
  description = "Name of the Azure OpenAI API"
  value       = module.api_operations.openai_api_name
}

output "openai_api_path" {
  description = "Path of the Azure OpenAI API"
  value       = module.api_operations.openai_api_path
}

output "subscription_primary_key" {
  description = "Primary subscription key for the Azure OpenAI API"
  value       = module.api_operations.subscription_primary_key
  sensitive   = true
}

output "subscription_secondary_key" {
  description = "Secondary subscription key for the Azure OpenAI API"
  value       = module.api_operations.subscription_secondary_key
  sensitive   = true
}
