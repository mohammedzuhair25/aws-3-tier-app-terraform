resource "aws_lb" "alb-app" {
  load_balancer_type = "application"
  internal           = true
  subnets            = [aws_subnet.private_1.id, aws_subnet.private_2.id]
  security_groups    = [aws_security_group.alb_app_sg.id]
  name               = "alb-app"
}

resource "aws_lb_target_group" "tg-app" {
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id
  health_check {
    enabled             = true
    path                = "/health"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }
  lifecycle {
  prevent_destroy = false
}
}

resource "aws_lb_listener" "listener-app" {
  load_balancer_arn = aws_lb.alb-app.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg-app.arn
  }

  
}
