
terraform {
  required_version = "~> 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}
provider "aws" {
  region = "us-east-1"
}
resource "random_string" "example" {
  length  = 8
  lower   = true
  upper   = false
  special = false
}
resource "aws_s3_bucket" "test" {
  bucket = "my-test-bucket-${random_string.example.result}"
  acl    = "private"

  tags = {
    Name        = "test-bucket"
    Environment = "Dev"
  }
}
output "bucket_name" {
  value = aws_s3_bucket.test.bucket
}