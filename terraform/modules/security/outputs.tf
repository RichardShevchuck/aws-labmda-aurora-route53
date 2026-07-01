output "lambda_sg_id" {
  value = aws_security_group.lambda_sg.id
}

output "aurora_sg_id" {
  value = aws_security_group.aurora_sg.id
}

output "endpoints_sg_id" {
  value = aws_security_group.endpoints_sg.id
}

