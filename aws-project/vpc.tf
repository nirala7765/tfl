resource "aws_vpc" "Demo-project-vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
      Name = "Demo-project-vpc"
    }
  
}

resource "aws_subnet" "Demo-project-public-subnet" {
   vpc_id = aws_vpc.Demo-project-vpc.id
   cidr_block = "10.0.0.0/24"
   tags = {
     Name = "Demo-project-subnet"
   }
  
}

resource "aws_internet_gateway" "Demo-project-igw" {
    vpc_id = aws_vpc.Demo-project-vpc.id
    tags = {
      Name = "Demo-project-igw"
    }
  
}

resource "aws_route_table" "Demo-project-rtb" {
    vpc_id = aws_vpc.Demo-project-vpc.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.Demo-project-igw.id
        }

  tags = {
    Name = "Demo-project-rtb"
  }
}

resource "aws_route_table_association" "Demo-project-rtb-assoc" {
    subnet_id = aws_subnet.Demo-project-public-subnet.id
    route_table_id = aws_route_table.Demo-project-rtb.id
  
}