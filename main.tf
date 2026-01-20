module "aws_vpc" {
  source = "./modules/vpc"

  vpc_cidr              = var.vpc_cidr
  vpc_name              = var.vpc_name
  public_subnet_cidr    = var.public_subnet_cidr
  private_subnet_1_cidr = var.private_subnet_1_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr
}

module "iam" {
  source     = "./modules/iam"
  group_name = var.iam_group_name
  users      = var.iam_users
}