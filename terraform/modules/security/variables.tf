variable "vpc_id" {
  description = "The VPC ID where the security group will be created"
  type        = string
}

variable "route_table_id" {
  description = "The route table IDs for the VPC endpoint"
  type        = string
}

variable "subnet_ids" {
  description = "The subnet IDs for the VPC endpoint"
  type        = list(string)
}

variable "aws_region" {
  description = "The AWS region"
  type        = string
}
