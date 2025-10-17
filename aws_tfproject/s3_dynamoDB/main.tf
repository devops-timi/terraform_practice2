terraform {
   required_providers {
     aws = {
       source  = "hashicorp/aws"
       version = "~> 5.92"
     }
   }

   required_version = ">= 1.6.0"
}

provider "aws" {
  region = "eu-north-1"
}

resource "aws_s3_bucket" "terraform-bucket" {
  bucket = "timi-first-tf-bucket"

  tags = {
    Name        = "terraform-bucket"
    Environment = "Dev"
  }
}

resource "aws_dynamodb_table" "terraform-lock" {
  name           = "terraform-Lock"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"


  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "terraform-lock"
    Environment = "Dev"
  }
}
