variable "table_name" {
  type        = string
  description = "Name of the DynamoDB table"
}

variable "pitr_enabled" {
  type        = bool
  default     = false
  description = "Enable Point-In-Time Recovery (recommend true for prod)"
}
