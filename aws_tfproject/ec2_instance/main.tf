terraform {
  backend "s3" {
    bucket         = "timi-first-tf-bucket"
    key            = "dev/terraform.tfstate"
    region         = "eu-north-1"
    dynamodb_table = "terraform-Lock"
    encrypt        = true
  }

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


#data "aws_ami" "ubuntu" {
#  most_recent = true
#  owners      = ["099720109477"] # Canonical's official AWS account ID

#  filter {
#    name   = "name"
#    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
#  }

#  filter {
#    name   = "virtualization-type"
#    values = ["hvm"]
#  }
# }

resource "aws_instance" "app_server" {
  ami           = "ami-01fd6fa49060e89a6"
  instance_type = "t3.micro"

  tags = {
    Name = "Terraform_Demo"
  }
}
