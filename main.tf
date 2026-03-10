terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
    null = {
      source  = "hashicorp/null"
      version = ">= 3.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"

  name                = var.name
  vpc_cidr_block      = var.vpc_cidr_block
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  tags                = var.tags
}

module "security" {
  source = "./modules/security"

  name          = var.name
  vpc_id        = module.vpc.vpc_id
  my_ip         = var.my_ip
  tags          = var.tags
}

module "compute" {
  source = "./modules/compute"

  name                 = var.name
  public_subnet_id     = module.vpc.public_subnet_id
  private_subnet_id    = module.vpc.private_subnet_id
  sg_bastion_id        = module.security.sg_bastion_id
  sg_private_ec2_id    = module.security.sg_private_ec2_id

  ssh_key_pair_name    = var.ssh_key_pair_name
  ssh_public_key       = var.ssh_public_key

  bastion_instance_type = var.bastion_instance_type
  private_instance_type = var.private_instance_type

  tags = var.tags
}
