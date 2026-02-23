provider "aws" {
  region = var.aws_region
  profile = "sso-joao"
}

module "vpc" {
  source = "./modules/vpc"

  name_prefix = var.name_prefix
  vpc_cidr    = var.vpc_cidr
  az          = var.az

  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
}

module "compute" {
  source = "./modules/compute"

  name_prefix = var.name_prefix

  vpc_id            = module.vpc.vpc_id
  public_subnet_id  = module.vpc.public_subnet_id
  private_subnet_id = module.vpc.private_subnet_id

  my_ip_cidr = var.my_ip_cidr
  key_name   = var.key_name

  instance_type = var.instance_type
}