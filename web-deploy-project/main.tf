terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
    random = {
      source = "hashicorp/random"
      version = "3.7.2"
    }
  }


// backend configuration

#   backend "s3" {
#     bucket         = "web-deploy-project"
#     key = "tft_xstate"
#     region = "eu-west-1"
#   }
  

  required_version = ">= 1.2"
}

provider "aws" {
  region = "us-east-1"
}

// to assign a random id to the bucket name
resource "random_id" "rand_id" {
    byte_length = 8
  
}

// to create an S3 bucket

resource "aws_s3_bucket" "webapp" {
    bucket = "web-application-s3-bucket-${random_id.rand_id.hex}" // using random id to make bucket name unique

  
}

// to create an S3 bucket object

resource "aws_s3_object" "index_html" { 
  bucket = aws_s3_bucket.webapp.bucket
  key    = "/index.html"
  source = "./index.html"
  content_type = "text/html"
  
}

// to create an S3 bucket webhosting configuration
resource "aws_s3_bucket_website_configuration" "webapp_config" {
  bucket = aws_s3_bucket.webapp.id

  index_document {
    suffix = "index.html"
  }

 
}

// to create an S3 bucket policy for public access block

resource "aws_s3_bucket_public_access_block" "webapp_block" {
  bucket = aws_s3_bucket.webapp.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

// bucket versioning

resource "aws_s3_bucket_versioning" "webapp_versioning" {
  bucket = aws_s3_bucket.webapp.id

  versioning_configuration {
    status = "Enabled"
  }
}

//bucket policy

resource "aws_s3_bucket_policy" "webapp_policy" {
  bucket = aws_s3_bucket.webapp.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = "*"
        Action = "s3:GetObject"
        Resource = "${aws_s3_bucket.webapp.arn}/*"
      }
    ]
  })
}

//output the bucket name and website URL

output "bucket_name" {
  value = aws_s3_bucket_website_configuration.webapp_config.website_endpoint
}