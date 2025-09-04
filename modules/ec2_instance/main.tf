variable "subnet1_id" {
  
}

variable "subnet2_id" {
  
}
variable "sg_id" {
  
}

resource "aws_instance" "instance1" {
  ami           = "ami-0360c520857e3138f" # Amazon Linux 2 AMI (HVM), SSD Volume Type
  instance_type = "t2.micro"
  subnet_id     = var.subnet1_id
  vpc_security_group_ids = [var.sg_id]
  associate_public_ip_address = true
  tags = {
    Name = "ec2-instance1"
  }
  
  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl enable httpd
              systemctl start httpd
              echo "<h1 style='color:green;'>Hello from EC2 Instance 1 (Subnet 1)</h1>" > /var/www/html/index.html
              EOF
  
}

resource "aws_instance" "instance2" {
  ami           = "ami-0360c520857e3138f" # Amazon Linux 2 AMI (HVM), SSD Volume Type
  instance_type = "t2.micro"
  subnet_id     = var.subnet2_id
  vpc_security_group_ids = [var.sg_id]
   associate_public_ip_address = true
  tags = {
    Name = "ec2-instance2"
  }
  
  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl enable httpd
              systemctl start httpd
              echo "<h1 style='color:green;'>Hello from EC2 Instance 2 (Subnet 2)</h1>" > /var/www/html/index.html
              EOF
  
}

output "instance1_id" {
  value = aws_instance.instance1.id
}

output "instance2_id" {
  value = aws_instance.instance2.id
}