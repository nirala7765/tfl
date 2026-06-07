resource "aws_instance" "Demo-project-ec2" {
    ami           = "ami-0f00d706c4a80fd93"  # Amazon Linux 2 AMI (HVM), SSD Volume Type
    instance_type = "t3.micro"
    subnet_id     = aws_subnet.Demo-project-public-subnet.id
    vpc_security_group_ids = [aws_security_group.Demo-Server-sg.id]
    associate_public_ip_address = true



    user_data = <<-EOF
                #!/bin/bash
                sudo yum install nginx -y
                sudo systemctl start nginx
                
                EOF

    tags = {
      Name = "Demo-project-Server"
    }
  
}

// making changes to the code 