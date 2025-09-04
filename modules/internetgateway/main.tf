provider "aws" {
  region = "us-east-1"
  
}

resource "aws_internet_gateway" "my_igw" {
  vpc_id = var.vpc_id
  tags = {
    Name = "my_igw"
  }
  
}
variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
  
}
output "igw_id" {
  value = aws_internet_gateway.my_igw.id
  
}