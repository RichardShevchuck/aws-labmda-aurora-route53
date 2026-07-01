# Networking variables


variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "eu-central-1"
}


variable "cidr_block_vpc" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}


variable "cidr_block_subnets" {
  description = "The CIDR block for the subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}


variable "availability_zones" {
  description = "The availability zones for the subnets"
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b"]

}
