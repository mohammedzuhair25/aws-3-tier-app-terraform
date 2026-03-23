
# Create a security group for RDS
resource "aws_security_group" "rds_sg" {
  name        = "rds_sg"
  description = "Allow MySQL access"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # Change to your IP range for security
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Create a subnet group for RDS
resource "aws_db_subnet_group" "default" {
  name       = "rds_subnet_group"
  subnet_ids = [aws_subnet.public_1.id, aws_subnet.public_2.id]

  tags = {
    Name = "RDS subnet group"
  }
}

# Create the RDS instance
resource "aws_db_instance" "mysql_free_tier" {
  allocated_storage    = 20               # Max free tier storage
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"    # Free tier eligible  
  username             = "admin"
  password             = "Password123!"   # Use a secure password
  parameter_group_name = "default.mysql8.0"
  db_name              = "mydb"
  skip_final_snapshot  = true
  publicly_accessible  = true
  db_subnet_group_name = aws_db_subnet_group.default.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  # Multi-AZ not free tier; comment this line if you want free tier
  # multi_az               = true
  tags = {
    Name = "MySQL-Free-Tier"
  }
}
