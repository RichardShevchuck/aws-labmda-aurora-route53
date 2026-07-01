resource "random_password" "db_password" {
  length  = 16
  special = false
}

resource "aws_db_subnet_group" "rds" {
  name       = "rds-subnet-group"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "rds" {
  identifier             = var.cluster_identifier
  engine                 = "postgres"
  engine_version         = var.engine_version
  instance_class         = "db.t3.micro"
  db_name                = var.database_name
  username               = var.master_username
  password               = random_password.db_password.result
  db_subnet_group_name   = aws_db_subnet_group.rds.name
  vpc_security_group_ids = [var.aurora_sg_id]
  skip_final_snapshot    = true
  publicly_accessible    = false
  allocated_storage      = 8
  tags                   = { Name = var.cluster_identifier }
}

resource "aws_secretsmanager_secret" "db_credentials" {
  name                    = "prod/rds/credentials"
  recovery_window_in_days = 0
}

resource "aws_secretsmanager_secret_version" "db_credentials" {
  secret_id = aws_secretsmanager_secret.db_credentials.id
  secret_string = jsonencode({
    username = var.master_username
    password = random_password.db_password.result
    host     = aws_db_instance.rds.address
    dbname   = var.database_name
  })
}
