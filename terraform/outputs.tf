output "dynamodb_table" { value = module.ddb.table_name }
output "shorten_function_name" { value = module.shorten_lambda.function_name }
output "redirect_function_name" { value = module.redirect_lambda.function_name }

output "api_invoke_url" {
  value       = module.api.invoke_url
  description = "Public API URL (POST /shorten, GET /{code})"
}
