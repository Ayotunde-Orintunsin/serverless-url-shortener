provider "aws" {
  region = "eu-west-2"
  default_tags {
    tags = {
      Project   = "serverless-url-shortener"
      ManagedBy = "Terraform"
      Workspace = terraform.workspace
    }
  }
}

locals {
  # Use workspace name as env suffix; "default" becomes "dev" for now
  env = terraform.workspace == "default" ? "dev" : terraform.workspace
}

module "ddb" {
  source       = "./modules/dynamodb"
  table_name   = "shortener-${local.env}"
  pitr_enabled = local.env == "prod"
}

module "shorten_lambda" {
  source             = "./modules/lambda"
  function_name      = "shortener-shorten-${local.env}"
  source_file        = "${path.module}/../lambda/shorten.py"
  handler            = "shorten.handler"
  table_name         = module.ddb.table_name
  table_arn          = module.ddb.table_arn
  log_retention_days = var.log_retention_days
}

module "redirect_lambda" {
  source             = "./modules/lambda"
  function_name      = "shortener-redirect-${local.env}"
  source_file        = "${path.module}/../lambda/redirect.py"
  handler            = "redirect.handler"
  table_name         = module.ddb.table_name
  table_arn          = module.ddb.table_arn
  log_retention_days = var.log_retention_days
}
