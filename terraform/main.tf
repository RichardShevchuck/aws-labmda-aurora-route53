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

module "lambda" {
  source                = "./modules/lambda"
  function_name         = var.lambda_function_name
  lambda_source_dir     = var.lambda_source_dir
  artifacts_bucket_name = var.lambda_bucket_name
  subnet_ids            = module.networking.subnet_ids
  lambda_sg_id          = module.security.lambda_sg_id
  secret_name           = module.database.secret_name
  secret_arn            = module.database.secret_arn
  db_endpoint           = module.database.db_endpoint
  db_name               = var.db_name
  aws_region            = var.aws_region
}

module "api_gateway" {
  source               = "./modules/api_gateway"
  lambda_invoke_arn    = module.lambda.lambda_invoke_arn
  lambda_function_name = module.lambda.lambda_function_name
}
