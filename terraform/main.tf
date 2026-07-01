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

module "security" {
  source         = "./modules/security"
  vpc_id         = module.networking.vpc_id
  route_table_id = module.networking.route_table_id
  subnet_ids     = module.networking.subnet_ids
  aws_region     = var.aws_region
}

module "database" {
  source             = "./modules/database"
  subnet_ids         = module.networking.subnet_ids
  aurora_sg_id       = module.security.aurora_sg_id
  cluster_identifier = var.db_cluster_identifier
  engine             = var.db_engine
  engine_version     = var.db_engine_version
  master_username    = var.db_master_username
  database_name      = var.db_name
}
