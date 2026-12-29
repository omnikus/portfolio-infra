data "aws_caller_identity" "current" {
  
}

locals {
  ecr_name = "${var.name}-api"
}

module "network" {
  source   = "../../modules/network"
  name     = var.name
  vpc_cidr = var.vpc_cidr
  azs      = var.azs
}

module "ecr" {
  count = var.enable_ecr ? 1 : 0
  source = "../../modules/ecr"
  name   = local.ecr_name
}

module "github_oidc" {
  source             = "../../modules/github-oidc"
  name               = var.name
  github_repository  = var.github_repository
  ecr_repository_arn = "arn:aws:ecr:${var.region}:${data.aws_caller_identity.current.account_id}:repository/${local.ecr_name}"
}

module "eks" {
  count  = var.enable_eks ? 1 : 0
  source = "../../modules/eks"

  name               = var.name
  private_subnet_ids = module.network.private_subnet_ids
}