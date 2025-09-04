provider "aws" {
  region = "us-east-1"
  
}

resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "my_vpc"
  }
  
}

resource "aws_subnet" "subnet1" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = var.subnet1_cidr
  availability_zone = "us-east-1a"
    tags = {
        Name = "my_subnet1"
    }
  
}

resource "aws_subnet" "subnet2" {
  vpc_id=aws_vpc.myvpc.id
  cidr_block=var.subnet2_cidr
}

resource "aws_security_group" "sg" {
    name        = "allow_ssh_http"
    description = "Allow SSH and HTTP inbound traffic"
    vpc_id      = aws_vpc.myvpc.id
    
    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
  
}

output "vpc_id" {
  value = aws_vpc.myvpc.id
  
}
output "subnet_ids" {
  value = [aws_subnet.subnet1.id, aws_subnet.subnet2.id]
  
}
output "sg_id" {
  value = aws_security_group.sg.id
  
}