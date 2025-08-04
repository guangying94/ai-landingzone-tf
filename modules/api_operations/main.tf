# API Operations Module
# Create Azure OpenAI API from OpenAPI specification
resource "azurerm_api_management_api" "azure_openai_api" {
  name                = var.openai_api_name
  resource_group_name = var.resource_group_name
  api_management_name = var.api_management_name
  revision            = "1"
  display_name        = var.openai_api_display_name
  path                = var.openai_api_path
  protocols           = ["https"]
  description         = var.openai_api_description

  service_url = var.openai_backend_url

  import {
    content_format = "openapi+json"
    content_value  = file("${path.module}/aoai-inference.json")
  }
}

# Create policy for Azure OpenAI API to use managed identity authentication
resource "azurerm_api_management_api_policy" "openai_policy" {
  api_name            = azurerm_api_management_api.azure_openai_api.name
  api_management_name = var.api_management_name
  resource_group_name = var.resource_group_name

  depends_on = [azurerm_api_management_api.azure_openai_api]

  lifecycle {
    create_before_destroy = true
  }

  xml_content = <<XML
<policies>
    <inbound>
        <base />
        <authentication-managed-identity resource="https://cognitiveservices.azure.com" output-token-variable-name="managed-id-access-token" ignore-error="false" />
        <set-header name="Authorization" exists-action="override">
            <value>@("Bearer " + (string)context.Variables["managed-id-access-token"])</value>
        </set-header>
        <llm-emit-token-metric>
            <dimension name="Subscription ID" />
        </llm-emit-token-metric>
    </inbound>
    <backend>
        <base />
    </backend>
    <outbound>
        <base />
    </outbound>
    <on-error>
        <base />
    </on-error>
</policies>
XML
}

# Create API Management named value for Azure OpenAI endpoint
resource "azurerm_api_management_named_value" "openai_endpoint" {
  name                = "openai-endpoint"
  resource_group_name = var.resource_group_name
  api_management_name = var.api_management_name
  display_name        = "aoai_endpoint"
  value               = var.openai_backend_url
  secret              = false
}

# Create API Management Product
resource "azurerm_api_management_product" "openai_product" {
  product_id            = var.product_id
  api_management_name   = var.api_management_name
  resource_group_name   = var.resource_group_name
  display_name          = var.product_display_name
  description           = var.product_description
  published             = var.product_published
  approval_required     = var.product_approval_required
  subscriptions_limit   = var.product_subscriptions_limit
}

# Associate Azure OpenAI API with Product
resource "azurerm_api_management_product_api" "openai_product_api" {
  api_name            = azurerm_api_management_api.azure_openai_api.name
  product_id          = azurerm_api_management_product.openai_product.product_id
  api_management_name = var.api_management_name
  resource_group_name = var.resource_group_name
}

# Create a subscription for the product
resource "azurerm_api_management_subscription" "openai_subscription" {
  api_management_name = var.api_management_name
  resource_group_name = var.resource_group_name
  product_id          = azurerm_api_management_product.openai_product.id
  display_name        = var.subscription_display_name
  state               = var.subscription_state
}
