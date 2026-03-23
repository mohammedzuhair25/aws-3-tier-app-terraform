resource "aws_launch_template" "lt-app" {
  image_id      = "ami-0c02fb55956c7d316"
  instance_type = var.instance_type
  name = "app-launch-template"

  depends_on = [aws_db_instance.mysql_free_tier]


  #user_data = filebase64("${path.module}/install-nginx.sh")

  user_data = base64encode(templatefile("${path.module}/backend-install.sh.tpl", {
  db_address = aws_db_instance.mysql_free_tier.address,
  db_username = aws_db_instance.mysql_free_tier.username,
  db_password = aws_db_instance.mysql_free_tier.password
}))


  vpc_security_group_ids = [aws_security_group.app_ec2_sg.id]

  iam_instance_profile {
    name = aws_iam_instance_profile.ssm_profile.name
  }

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "terraform-app-instance"
    }
  }
}
