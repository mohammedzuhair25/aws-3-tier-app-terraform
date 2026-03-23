resource "aws_autoscaling_group" "asg-app" {
  desired_capacity    = var.desired_capacity
  min_size            = var.min_size
  max_size            = var.max_size
  name = "app-asg"

  vpc_zone_identifier = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ]

  target_group_arns = [aws_lb_target_group.tg-app.arn]

  launch_template {
    id      = aws_launch_template.lt-app.id
    version = "$Latest"
  }

  health_check_type = "ELB"

}
