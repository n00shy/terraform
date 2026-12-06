
terraform {
  required_version = ">= 1.7.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.67.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.9.1"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Generate a random ID for bucket uniqueness
resource "random_id" "bucket_id" {
  byte_length = 4
}

# S3 Bucket
resource "aws_s3_bucket" "bucket" {
  bucket = "my-unique-bucket-${random_id.bucket_id.hex}"
}

# Public Access Configuration
resource "aws_s3_bucket_public_access_block" "bucket_public_access_block" {
  bucket = aws_s3_bucket.bucket.id

  block_public_acls       = true
  block_public_policy     = false
  ignore_public_acls      = true
  restrict_public_buckets = false
}

# Bucket Policy
resource "aws_s3_bucket_policy" "bucket_policy" {
  bucket = aws_s3_bucket.bucket.id

  depends_on = [
    aws_s3_bucket_public_access_block.bucket_public_access_block
  ]

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"

        Resource = "${aws_s3_bucket.bucket.arn}/*"
      }
    ]
  })
}

# Static Website Configuration
resource "aws_s3_bucket_website_configuration" "bucket_website" {
  bucket = aws_s3_bucket.bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "fail.html"
  }
}

# Upload Index HTML
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.bucket.id
  key          = "index.html"
  source       = "index.html"
  content_type = "text/html"
  etag         = filemd5("index.html")
}

# Upload Error HTML
resource "aws_s3_object" "fail" {
  bucket       = aws_s3_bucket.bucket.id
  key          = "fail.html"
  source       = "fail.html"
  content_type = "text/html"
  etag         = filemd5("fail.html")
}

# Website Endpoint
output "website_endpoint" {
  value = aws_s3_bucket_website_configuration.bucket_website.website_endpoint
}

output "bucket_name" {
  value = aws_s3_bucket.bucket.id
}
