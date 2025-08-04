# Azure API Management Terraform Infrastructure

This Terraform configuration creates an Azure API Management instance with a sample CRUD API using a modular approach.

## Important References
- [Import Azure OpenAI API](https://learn.microsoft.com/en-us/azure/api-management/azure-openai-api-from-specification)
- [Azure OpenAI API Specification](https://github.com/Azure/azure-rest-api-specs/blob/main/specification/cognitiveservices/data-plane/AzureOpenAI/inference/stable/2024-10-21/inference.json)
- [Azure API Management AI Gateway Policy](https://learn.microsoft.com/en-us/azure/api-management/api-management-policies#ai-gateway)


## Architecture

The infrastructure is organized into three main modules:

1. **Resource Group Module** (`modules/resource_group/`) - Creates and manages the Azure resource group
2. **API Management Module** (`modules/api_management/`) - Provisions the Azure API Management instance
3. **API Operations Module** (`modules/api_operations/`) - Creates APIs, products, and subscriptions

## Resources Created

1. **Resource Group** - Container for all resources
2. **Azure API Management** - Serverless (Consumption) SKU
3. **Sample CRUD API** - Complete API with GET, POST, PUT, DELETE operations
4. **API Product** - Groups the API for subscription management
5. **API Subscription** - Provides access keys for the API

## Project Structure

```
├── main.tf                           # Root module configuration
├── variables.tf                      # Root module variables
├── outputs.tf                        # Root module outputs
├── terraform.tfvars.example          # Example configuration
├── README.md                         # This file
└── modules/
    ├── resource_group/
    │   ├── main.tf                   # Resource group resources
    │   ├── variables.tf              # Resource group variables
    │   └── outputs.tf                # Resource group outputs
    ├── api_management/
    │   ├── main.tf                   # API Management resources
    │   ├── variables.tf              # API Management variables
    │   └── outputs.tf                # API Management outputs
    └── api_operations/
        ├── main.tf                   # API, Product, Subscription resources
        ├── variables.tf              # API operations variables
        └── outputs.tf                # API operations outputs
```

## Prerequisites

- Azure CLI installed and authenticated
- Terraform installed (version 1.0+)
- Valid Azure subscription

## Usage

1. **Clone and navigate to the directory:**
   ```bash
   cd /Users/marcus/Development/ai-landingzone-tf
   ```

2. **Initialize Terraform:**
   ```bash
   terraform init
   ```

3. **Review and customize variables (optional):**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your preferred values
   ```

4. **Plan the deployment:**
   ```bash
   terraform plan
   ```

5. **Apply the configuration:**
   ```bash
   terraform apply
   ```

6. **Get the outputs:**
   ```bash
   terraform output
   # For sensitive outputs (subscription keys):
   terraform output -json subscription_primary_key
   ```


## Configuration

### Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `resource_group_name` | Name of the resource group | `rg-apim-demo` |
| `location` | Azure region | `East US` |
| `apim_name` | API Management instance name | `apim-demo-001` |
| `publisher_name` | Publisher organization name | `Demo Organization` |
| `publisher_email` | Publisher email address | `admin@example.com` |
| `environment` | Environment tag | `demo` |
| `backend_service_url` | Backend service URL | `https://jsonplaceholder.typicode.com` |
| `openai_backend_url` | Azure OpenAI backend URL | `https://xxx.openai.azure.com/openai` |

### Outputs

- `api_management_gateway_url` - The API gateway URL
- `api_management_developer_portal_url` - Developer portal URL
- `subscription_primary_key` - Primary subscription key (sensitive)
- `subscription_secondary_key` - Secondary subscription key (sensitive)

## Testing the API

Once deployed, you can test the API using the gateway URL and subscription key:

```bash
# Get the gateway URL and subscription key
GATEWAY_URL=$(terraform output -raw api_management_gateway_url)
SUBSCRIPTION_KEY=$(terraform output -raw subscription_primary_key)

# Test POST Azure OpenAI API
curl -X POST \
     -H "Ocp-Apim-Subscription-Key: $SUBSCRIPTION_KEY" \
     -H "Content-Type: application/json" \
     -d '{
  "messages": [
    {
      "role": "system",
      "content": "You are an AI assistant that tells jokes."
    },
    {
      "role": "user", 
      "content": "Tell me a joke"
    }
  ],
  "temperature": 1,
  "max_tokens": 150
}' \
     "$GATEWAY_URL/openai/deployments/gpt-4o-mini/chat/completions?api-version=2024-12-01-preview"
```

## Clean Up

To destroy the resources:

```bash
terraform destroy
```

## Notes

- The API Management instance uses the Consumption (serverless) SKU, which is pay-per-use
- The sample API is configured to use JSONPlaceholder as a mock backend service
- Subscription keys are marked as sensitive outputs for security
- The API includes full OpenAPI 3.0 specification for proper documentation

## Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Client        │───▶│  API Management  │───▶│  Backend API    │
│   Application   │    │  (Consumption)   │    │  Service        │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                              │
                              ▼
                       ┌──────────────────┐
                       │  Developer       │
                       │  Portal          │
                       └──────────────────┘
```
