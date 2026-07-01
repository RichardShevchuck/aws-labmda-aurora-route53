output "secret_name" {
  value = aws_secretsmanager_secret.db_credentials.name
}

output "db_endpoint" {
  value = aws_db_instance.rds.address
}

output "secret_arn" {
  value = aws_secretsmanager_secret.db_credentials.arn
}

