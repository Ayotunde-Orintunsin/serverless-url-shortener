variable "api_name" {
  type        = string
  description = "Name of the REST API"
}

variable "stage_name" {
  type        = string
  default     = "v1"
  description = "API Gateway stage name (e.g. v1, dev, prod)"
}

variable "shorten_lambda_invoke_arn" {
  type        = string
  description = "invoke_arn of the shorten Lambda"
}

variable "shorten_lambda_function_name" {
  type        = string
  description = "Function name of the shorten Lambda (for permissions)"
}

variable "redirect_lambda_invoke_arn" {
  type        = string
  description = "invoke_arn of the redirect Lambda"
}

variable "redirect_lambda_function_name" {
  type        = string
  description = "Function name of the redirect Lambda (for permissions)"
}

variable "log_retention_days" {
  type    = number
  default = 7
}
