output "api_id" {
  value       = aws_api_gateway_rest_api.this.id
  description = "ID of the REST API"
}

output "invoke_url" {
  value       = aws_api_gateway_stage.this.invoke_url
  description = "Base URL for the deployed stage"
}

output "execution_arn" {
  value       = aws_api_gateway_rest_api.this.execution_arn
  description = "Execution ARN (used by Lambda permissions, custom domain, etc.)"
}
