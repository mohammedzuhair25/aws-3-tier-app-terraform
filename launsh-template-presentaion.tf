resource "aws_launch_template" "lt" {
  image_id      = "ami-0c02fb55956c7d316"
  instance_type = var.instance_type
  name = "presentation-launch-template"

  depends_on = [aws_lb_target_group.tg-app]


  #user_data = filebase64("${path.module}/install-nginx.sh")

  user_data = base64encode(templatefile("${path.module}/frontend-install.sh.tpl", {
  alb-app-dns = aws_lb.alb-app.dns_name
}))


  vpc_security_group_ids = [aws_security_group.presentation_ec2_sg.id]

  iam_instance_profile {
    name = aws_iam_instance_profile.ssm_profile.name
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "terraform-presentation-instance"
    }
  }
}
