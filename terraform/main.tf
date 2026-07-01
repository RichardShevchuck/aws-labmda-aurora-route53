terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }

  required_version = ">= 1.0.0"
}

provider "aws" {
  region = var.aws_region
}


module "networking" {
  source             = "./modules/networking"
  cidr_block_vpc     = var.cidr_block_vpc
  cidr_block_subnets = var.cidr_block_subnets
  availability_zones = var.availability_zones
}
