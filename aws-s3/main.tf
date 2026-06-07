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

resource "aws_s3_bucket" "creation-s3-bucket" {
    bucket = "demo-s3-bucket-${random_id.rand_id.hex}" // using random id to make bucket name unique

  
}

// to create an S3 bucket object

resource "aws_s3_object" "aws_s3_bucket" { 
  bucket = aws_s3_bucket.creation-s3-bucket.bucket
  key    = "example.txt"
  source = "./myfile.txt"
  
}
