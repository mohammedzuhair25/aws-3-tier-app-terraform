output "alb_presentation_dns" {
  value = aws_lb.alb.dns_name
}

output "alb_app_dns" {
  value = aws_lb.alb-app.dns_name
}

# Suppose this is your RDS output
output "rds_endpoint" {
  value = aws_db_instance.mysql_free_tier.endpoint
}