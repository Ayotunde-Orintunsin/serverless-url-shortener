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
