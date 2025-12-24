resource "aws_lb_target_group" "tg_01" {
  name        = "tg01"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = aws_vpc.tf_vpc_01.id
  target_type = "instance"

  health_check {
    enabled             = true
    interval            = 30
    path                = "/"
    protocol            = "HTTP"
    healthy_threshold   = 5
    unhealthy_threshold = 2
    timeout             = 5
    matcher             = "200"
  }

  tags = {
    Name    = "App1TargetGroup"
    Service = "App1"
    Owner   = "User"
    Project = "Web Service"
  }
}