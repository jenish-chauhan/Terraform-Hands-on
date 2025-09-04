
variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
  
}

variable "my_igw" {
  description = "The ID of the Internet Gateway"
  type        = string
  
}
variable "subnet_ids" {
  type = list(string)
}

resource "aws_route_table" "this" {
  vpc_id = var.vpc_id
  tags = {
    Name = "my_route_table"
  }
  route = {
    cidr_block = "0.0.0.0/0"
    gateway_id = var.my_igw
  }
  
}


//add two subnets to the route table
resource "aws_route_table_association" "subnet1_association" {
  for_each = toset(var.subnet_ids)
  subnet_id      = each.value
 route_table_id = aws_route_table.this.id
  
}