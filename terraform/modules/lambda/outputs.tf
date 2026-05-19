output "function_name" {
  value       = aws_lambda_function.this.function_name
  description = "Deployed Lambda function name"
}

output "function_arn" {
  value       = aws_lambda_function.this.arn
  description = "Deployed Lambda function ARN"
}

output "invoke_arn" {
  value       = aws_lambda_function.this.invoke_arn
  description = "Invocation ARN (used by API Gateway integration)"
}
