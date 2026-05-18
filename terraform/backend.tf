terraform {
  backend "s3" {
    bucket         = "ecodeepzone-tfstate-365646128279"
    region         = "eu-west-2"
    key            = "serverless-url-shortener/terraform.tfstate"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}
