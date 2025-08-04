# Azure OpenAI API variables
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "api_management_name" {
  description = "Name of the API Management instance"
  type        = string
}

variable "openai_api_name" {
  description = "Name of the Azure OpenAI API"
  type        = string
  default     = "azure-openai-api"
}

variable "openai_api_display_name" {
  description = "Display name of the Azure OpenAI API"
  type        = string
  default     = "Azure OpenAI Service API"
}

variable "openai_api_path" {
  description = "Path of the Azure OpenAI API"
  type        = string
  default     = "openai"
}

variable "openai_api_description" {
  description = "Description of the Azure OpenAI API"
  type        = string
  default     = "Azure OpenAI Service API for completions, chat, embeddings, and more"
}

variable "openai_backend_url" {
  description = "Backend URL for Azure OpenAI service"
  type        = string
}

# Product variables
variable "product_id" {
  description = "ID of the product"
  type        = string
}

variable "product_display_name" {
  description = "Display name of the product"
  type        = string
}

variable "product_description" {
  description = "Description of the product"
  type        = string
}

variable "product_published" {
  description = "Whether the product is published"
  type        = bool
  default     = true
}

variable "product_approval_required" {
  description = "Whether approval is required for the product"
  type        = bool
  default     = false
}

variable "product_subscriptions_limit" {
  description = "Subscription limit for the product"
  type        = number
  default     = 1000
}

# Subscription variables
variable "subscription_display_name" {
  description = "Display name of the subscription"
  type        = string
}

variable "subscription_state" {
  description = "State of the subscription"
  type        = string
  default     = "active"
}
