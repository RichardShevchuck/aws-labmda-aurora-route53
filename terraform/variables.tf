# General
variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
}

# Networking
variable "cidr_block_vpc" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "cidr_block_subnets" {
  description = "The CIDR block for the subnets"
  type        = list(string)
}

variable "availability_zones" {
  description = "The availability zones for the subnets"
  type        = list(string)
}

# Database
variable "db_cluster_identifier" {
  description = "The identifier for the Aurora cluster"
  type        = string
}

variable "db_engine" {
  description = "The Aurora engine type"
  type        = string
}

variable "db_engine_version" {
  description = "The version of the Aurora engine"
  type        = string
}

variable "db_master_username" {
  description = "The master username for the Aurora cluster"
  type        = string
}

variable "db_name" {
  description = "The name of the database"
  type        = string
}

# Lambda
variable "lambda_function_name" {
  description = "Name of the Lambda function"
  type        = string
}

variable "lambda_source_dir" {
  description = "Path to the Lambda source code directory"
  type        = string
}

variable "lambda_bucket_name" {
  description = "S3 bucket name for Lambda artifacts"
  type        = string
}
