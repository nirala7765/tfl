terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.2"
}

provider "aws" {
  region = var.region
}

locals {
  Project = "My_project"
}

resource "aws_vpc" "main_vpc" {
    cidr_block = "10.0.0.0/16"

    tags = {
      Name = "${local.Project}_vpc"
    }
  
}

resource "aws_subnet" "main_subnets" {
    vpc_id            = aws_vpc.main_vpc.id
    cidr_block        = "10.0.${count.index}.0/24"
    count = 2

    tags = {
      Name = "${local.Project}_subnet_${count.index + 1}"
    }
  
}


resource "aws_instance" "servers_created" {
ami = "ami-020cba7c55df1f615"
instance_type = "t2.micro"
count = 4
subnet_id = element(aws_subnet.main_subnets[*].id, count.index % length(aws_subnet.main_subnets))

tags = {
  Name = "${local.Project}_instance_${count.index}"
}
  
}