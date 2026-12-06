terraform {
  required_version = "~> 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "random" {
  version = "~> 3.5"
}
provider "aws" {
  region = "us-east-1"
}
provider "aws" {
    region = "us-west-1"
    alias  = "us-west-1"
}
resource "aws_s3_bucket" "s3-east-bucket" {
    bucket = "some-random-name-asdfkgkgkldsla"
}
resource "aws_s3_bucket" "s3-west-bucket" {
    bucket = "some-random-name-asdfkgkgkldsla-west"
    provider = aws.us-west-1
}