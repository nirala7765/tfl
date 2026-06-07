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

data "aws_ami" "ami_name" {
    most_recent = true
    filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
    owners = ["amazon"]

    
    
  
}

data "aws_security_group" "mysg_name" {

    tags = {
      Name = "My_Created"    
      ENV="PROD"


    }
  
}

output "aws_ami" {
    value = data.aws_ami.ami_name.id
  
}

output "aws_my_sg" {
    value = data.aws_security_group.mysg_name.id
  
}

resource "aws_instance" "my_ec2_instance" {
    ami           = data.aws_ami.ami_name.id
    instance_type = var.aws_instance_type
    
    root_block_device {
        volume_size = var.ec2_config.V_size
        volume_type = var.ec2_config.V_type
        delete_on_termination = true
    }
    
    tags = {
        Name = "my_ec2_instance"
    }
  
}