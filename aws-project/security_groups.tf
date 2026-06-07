resource "aws_security_group" "Demo-Server-sg" {
    vpc_id = aws_vpc.Demo-project-vpc.id
    name        = "Demo-Server-sg"
  
    description = "Allow HTTP and SSH inbound traffic"

    #inbound rules
    ingress {
        from_port = 80
        to_port   = 80
        protocol  = "tcp"       

        cidr_blocks = ["0.0.0.0/0"]

    }

    #outbound rules

    egress {
        from_port = 0
        to_port   = 0
        protocol  = "-1"       

        cidr_blocks = ["0.0.0.0/0"]

    }

}