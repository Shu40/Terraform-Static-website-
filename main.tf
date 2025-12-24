terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.27.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

# Random ID for unique bucket name
resource "random_id" "rand_id" {
  byte_length = 6
}

# S3 Bucket
resource "aws_s3_bucket" "mybucket" {
  bucket = lower("nirala-terraform-${random_id.rand_id.hex}")
}

# Ownership Controls (VERY IMPORTANT)
resource "aws_s3_bucket_ownership_controls" "mybucket" {
  bucket = aws_s3_bucket.mybucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

# Public Access Block (disable all blocks)
resource "aws_s3_bucket_public_access_block" "mybucket" {
  bucket = aws_s3_bucket.mybucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Public Read Policy
resource "aws_s3_bucket_policy" "mybucket_policy" {
  depends_on = [
    aws_s3_bucket_public_access_block.mybucket,
    aws_s3_bucket_ownership_controls.mybucket
  ]

  bucket = aws_s3_bucket.mybucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "arn:aws:s3:::${aws_s3_bucket.mybucket.bucket}/*"
      }
    ]
  })
}

# Website Configuration
resource "aws_s3_bucket_website_configuration" "mybucket" {
  bucket = aws_s3_bucket.mybucket.id

  index_document {
    suffix = "index.html"
  }
}

# Upload index.html
resource "aws_s3_object" "index_html" {
  bucket       = aws_s3_bucket.mybucket.bucket
  key          = "index.html"
  source       = "./index.html"
  content_type = "text/html"
}

# Upload style.css
resource "aws_s3_object" "style_css" {
  bucket       = aws_s3_bucket.mybucket.bucket
  key          = "style.css"
  source       = "./style.css"
  content_type = "text/css"
}

# Website URL Output
output "website_url" {
  value = aws_s3_bucket_website_configuration.mybucket.website_endpoint
}
