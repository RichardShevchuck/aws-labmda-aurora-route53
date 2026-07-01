variable "function_name" {
  description = "Name of the Lambda function"
  type        = string
}

variable "lambda_source_dir" {
  description = "Path to the Lambda source code directory"
  type        = string
}

variable "artifacts_bucket_name" {
  description = "Name of the S3 bucket for Lambda artifacts"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for Lambda VPC config"
  type        = list(string)
}

variable "lambda_sg_id" {
  description = "Security group ID for Lambda"
  type        = string
}

variable "secret_name" {
  description = "Name of the Secrets Manager secret with DB credentials"
  type        = string
}

variable "secret_arn" {
  description = "ARN of the Secrets Manager secret"
  type        = string
}

variable "db_endpoint" {
  description = "Aurora cluster endpoint"
  type        = string
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}
