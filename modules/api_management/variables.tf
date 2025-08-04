variable "apim_name" {
  description = "Name of the API Management instance"
  type        = string
}

variable "location" {
  description = "Azure region for the API Management instance"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "publisher_name" {
  description = "Publisher name for API Management"
  type        = string
}

variable "publisher_email" {
  description = "Publisher email for API Management"
  type        = string
}

variable "sku_name" {
  description = "SKU name for API Management"
  type        = string
  default     = "Consumption_0"
}

variable "tags" {
  description = "Tags to apply to the API Management instance"
  type        = map(string)
  default     = {}
}
