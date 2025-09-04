variable "vpc_id" {
  
}

variable "subnets" {
  type = list(string)
  
}
variable "sg_id" {}
variable "ec2_ids" {
  type = list(string)
}

# Load Balancer
resource "aws_lb" "this" {
  name               = "my-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.sg_id]
  subnets            = var.subnets

  tags = {
    Name = "my-alb"
  }
}
# Target Group
resource "aws_lb_target_group" "this" {
  name     = "my-target-group"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
}
# Register EC2 Instances to Target Group
resource "aws_lb_target_group_attachment" "ec2_1" {
  target_group_arn = aws_lb_target_group.this.arn
  target_id        = var.ec2_ids[0]
  port             = 80
}

resource "aws_lb_target_group_attachment" "ec2_2" {
  target_group_arn = aws_lb_target_group.this.arn
  target_id        = var.ec2_ids[1]
  port             = 80
}

# Listener
resource "aws_lb_listener" "this" {
  load_balancer_arn = aws_lb.this.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this.arn
  }
}

output "alb_dns_name" {
  value = aws_lb.this.dns_name
}