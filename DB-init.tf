# MySQL provider
provider "mysql" {
  endpoint = "${aws_db_instance.mysql_free_tier.endpoint}:3306"
  username = aws_db_instance.mysql_free_tier.username
  password = aws_db_instance.mysql_free_tier.password
}

resource "null_resource" "init_db" {
 depends_on = [aws_db_instance.mysql_free_tier]

 provisioner "local-exec" {
   command = "mysql -h ${aws_db_instance.mysql_free_tier.address} -P 3306 -u ${aws_db_instance.mysql_free_tier.username} -p${aws_db_instance.mysql_free_tier.password} < ${path.module}/init.sql"
 }
}
