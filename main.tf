# Configure the Azure Provider
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}

# Local values for common tags
locals {
  common_tags = {
    Environment = var.environment
    Project     = "Azure-API-Management"
  }
}

# Resource Group Module
module "resource_group" {
  source = "./modules/resource_group"

  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = local.common_tags
}

# API Management Module
module "api_management" {
  source = "./modules/api_management"

  apim_name           = var.apim_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  publisher_name      = var.publisher_name
  publisher_email     = var.publisher_email
  sku_name            = "Consumption_0"
  tags                = local.common_tags

  depends_on = [module.resource_group]
}

# API Operations Module
module "api_operations" {
  source = "./modules/api_operations"

  resource_group_name          = module.resource_group.name
  api_management_name          = module.api_management.name
  
  # Azure OpenAI API configuration
  openai_backend_url           = var.openai_backend_url
  
  # Product configuration
  product_id                   = "openai-product"
  product_display_name         = "Azure OpenAI API Product"
  product_description          = "Product for Azure OpenAI API operations"
  
  # Subscription configuration
  subscription_display_name    = "Azure OpenAI API Subscription"

  depends_on = [module.api_management]
}
