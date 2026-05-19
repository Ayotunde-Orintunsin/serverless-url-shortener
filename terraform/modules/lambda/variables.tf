variable "function_name" {
  type        = string
  description = "Lambda function name"
}

variable "source_file" {
  type        = string
  description = "Path to the Python source file"
}

variable "handler" {
  type        = string
  default     = "index.handler"
  description = "Lambda handler in module.function format"
}

variable "table_name" {
  type        = string
  description = "DynamoDB table name (injected as env var TABLE_NAME)"
}

variable "table_arn" {
  type        = string
  description = "DynamoDB table ARN (used for least-privilege IAM)"
}

variable "base_url" {
  type        = string
  default     = ""
  description = "Public base URL (injected as env var BASE_URL)"
}

variable "log_retention_days" {
  type        = number
  default     = 7
  description = "CloudWatch log retention period in days"
}
