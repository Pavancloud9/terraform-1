terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.35.1"
    }
  }
  backend "s3" {
    bucket         = "expense-state-file"
    key            = "ec2-demo-s3-bucket"
    region         = "us-east-1"
    dynamodb_table = "expense-dynamo-db"
}

}

provider "aws" {
  region = "us-east-1"
  # Configuration options
}

