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
  region = "us-east-1"
}

// Create a VPC

resource "aws_vpc" "my_vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
      Name = "my_vpc"
    }
  
}

// Create a public subnet in the VPC

resource "aws_subnet" "my_public_subnet" {
   vpc_id = aws_vpc.my_vpc.id
   cidr_block = "10.0.1.0/24"
   tags = {
     Name = "my_public_subnet"
   }

}

//create a private subnet in the VPC

resource "aws_subnet" "my_private_subnet" {
   vpc_id = aws_vpc.my_vpc.id
   cidr_block = "10.0.2.0/24"
   tags = {
     Name = "my_private_subnet"
   }
  
}

// Create an internet gateway for the VPC

resource "aws_internet_gateway" "my_igw" {
    vpc_id = aws_vpc.my_vpc.id
    tags = {
      Name = "my_igw"
    }
  
}

//create a route table for the public subnet

resource "aws_route_table" "my_rtb" {
    vpc_id = aws_vpc.my_vpc.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my_igw.id
    }

    tags = {
      Name = "my_rtb"
    }
  
}

// Associate the route table with the public subnet

resource "aws_route_table_association" "my-rtb_ass" {
    subnet_id = aws_subnet.my_public_subnet.id
    route_table_id = aws_route_table.my_rtb.id
}

// create a Ec2 instance in the public subnet under the VPC

resource "aws_instance" "my_ec2_instance" {
    ami           = "ami-020cba7c55df1f615" // Replace with a valid AMI ID
    instance_type = "t2.micro"
    subnet_id     = aws_subnet.my_public_subnet.id
    tags = {
      Name = "my_ec2_instance"
    }
  
   
  
}

// main file for creating VPC, subnets, internet gateway, route table and EC2 instance.