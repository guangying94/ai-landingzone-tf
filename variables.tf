# Input Variables
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-apim-demo"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "East US"
}

variable "apim_name" {
  description = "Name of the API Management instance"
  type        = string
  default     = "apim-demo-001"
}

variable "publisher_name" {
  description = "Publisher name for API Management"
  type        = string
  default     = "Demo Organization"
}

variable "publisher_email" {
  description = "Publisher email for API Management"
  type        = string
  default     = "admin@example.com"
}

variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "demo"
}

variable "openai_backend_url" {
  description = "Backend URL for Azure OpenAI service (e.g., https://your-openai-resource.openai.azure.com/openai)"
  type        = string
  default     = "https://gt-aoai-sweden.openai.azure.com/openai"
}
